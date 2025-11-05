#!/usr/bin/env bash
set -euo pipefail

# --------- CONFIG ---------
REF="GCF_000001405.40_GRCh38.p14_genomic.fna"
TUMOR_BAM="tumor.markdup.bam"
NORMAL_BAM="normal.markdup.bam"
OUTDIR="results/somatic_variants"
THREADS=4
# Set to your downloaded Funcotator data sources directory for hg38:
FUNCOTATOR_DS="resources/funcotator_dataSources.v1.8.hg38"
# --------------------------

mkdir -p "$OUTDIR"

# sanity checks
for f in "$REF" "$TUMOR_BAM" "$NORMAL_BAM" "${REF}.fai" "${REF}.dict" "${TUMOR_BAM%.bam}.bai" "${NORMAL_BAM%.bam}.bai"; do
  [[ -s "$f" ]] || { echo "ERROR: missing $f"; exit 1; }
done
[[ -d "$FUNCOTATOR_DS" ]] || { echo "ERROR: Funcotator data sources not found at $FUNCOTATOR_DS"; exit 1; }

# auto-detect sample names (SM tags)
get_sm () { samtools view -H "$1" | awk -F'\t' '/^@RG/ {for(i=1;i<=NF;i++) if($i ~ /^SM:/){split($i,a,":"); print a[2]; exit}}'; }
TUMOR_SM=$(get_sm "$TUMOR_BAM")
NORMAL_SM=$(get_sm "$NORMAL_BAM")
: "${TUMOR_SM:?Failed to detect tumor SM from $TUMOR_BAM}"
: "${NORMAL_SM:?Failed to detect normal SM from $NORMAL_BAM}"

echo "[i] Tumor SM:  $TUMOR_SM"
echo "[i] Normal SM: $NORMAL_SM"

# 1) Mutect2
gatk Mutect2 \
  -R "$REF" \
  -I "$TUMOR_BAM" -tumor "$TUMOR_SM" \
  -I "$NORMAL_BAM" -normal "$NORMAL_SM" \
  --native-pair-hmm-threads $THREADS \
  -O "$OUTDIR/somatic.unfiltered.vcf"

# 2) FilterMutectCalls
gatk FilterMutectCalls \
  -R "$REF" \
  -V "$OUTDIR/somatic.unfiltered.vcf" \
  -O "$OUTDIR/somatic.filtered.vcf" \
  --statistics-file "$OUTDIR/somatic.filtered.vcf.filteringStats.tsv"

gatk IndexFeatureFile -I "$OUTDIR/somatic.filtered.vcf" || true

# 3) Annotation with Funcotator (hg38)
gatk Funcotator \
  --variant "$OUTDIR/somatic.filtered.vcf" \
  --reference "$REF" \
  --ref-version hg38 \
  --data-sources-path "$FUNCOTATOR_DS" \
  --transcript-selection-mode CANONICAL \
  --output "$OUTDIR/somatic_annotated.vcf" \
  --output-file-format VCF

echo "[✓] Somatic pipeline + annotation done."
echo "     Outputs:"
echo "       - $OUTDIR/somatic.filtered.vcf"
echo "       - $OUTDIR/somatic_annotated.vcf"
