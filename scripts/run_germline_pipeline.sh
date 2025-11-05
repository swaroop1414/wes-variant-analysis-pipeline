#!/usr/bin/env bash
set -euo pipefail

# --------- CONFIG ---------
REF="GCF_000001405.40_GRCh38.p14_genomic.fna"
NORMAL_BAM="normal.markdup.bam"
OUTDIR="results/germline_variants"
THREADS=4
EMIT_GVCF=true
# Set to your downloaded Funcotator data sources directory for hg38:
FUNCOTATOR_DS="resources/funcotator_dataSources.v1.8.hg38"
# --------------------------

mkdir -p "$OUTDIR"

# sanity checks
for f in "$REF" "$NORMAL_BAM" "${REF}.fai" "${REF}.dict" "${NORMAL_BAM%.bam}.bai"; do
  [[ -s "$f" ]] || { echo "ERROR: missing $f"; exit 1; }
done
[[ -d "$FUNCOTATOR_DS" ]] || { echo "ERROR: Funcotator data sources not found at $FUNCOTATOR_DS"; exit 1; }

# sample name (SM)
NORMAL_SM=$(samtools view -H "$NORMAL_BAM" | awk -F'\t' '/^@RG/ {for(i=1;i<=NF;i++) if($i ~ /^SM:/){split($i,a,":"); print a[2]; exit}}')
: "${NORMAL_SM:?Failed to detect SM from $NORMAL_BAM}"
echo "[i] Normal SM: $NORMAL_SM"

if $EMIT_GVCF; then
  gatk --java-options "-Xmx6g" HaplotypeCaller \
    -R "$REF" \
    -I "$NORMAL_BAM" \
    -O "$OUTDIR/germline_raw.g.vcf.gz" \
    -ERC GVCF \
    --native-pair-hmm-threads $THREADS

  gatk GenotypeGVCFs \
    -R "$REF" \
    -V "$OUTDIR/germline_raw.g.vcf.gz" \
    -O "$OUTDIR/germline_genotyped.vcf"
  RAW_VCF="$OUTDIR/germline_genotyped.vcf"
else
  gatk --java-options "-Xmx6g" HaplotypeCaller \
    -R "$REF" \
    -I "$NORMAL_BAM" \
    -O "$OUTDIR/germline_raw.vcf" \
    --native-pair-hmm-threads $THREADS
  RAW_VCF="$OUTDIR/germline_raw.vcf"
fi

# Split SNPs/INDELs
gatk SelectVariants -R "$REF" -V "$RAW_VCF" --select-type-to-include SNP   -O "$OUTDIR/germline_raw_snps.vcf"
gatk SelectVariants -R "$REF" -V "$RAW_VCF" --select-type-to-include INDEL -O "$OUTDIR/germline_raw_indels.vcf"

# Filter SNPs
gatk VariantFiltration \
  -R "$REF" \
  -V "$OUTDIR/germline_raw_snps.vcf" \
  --filter-expression "QD < 2.0 || FS > 60.0 || MQ < 40.0" \
  --filter-name "SNP_Filter" \
  -O "$OUTDIR/germline_filtered_snps.vcf"

# Filter INDELs
gatk VariantFiltration \
  -R "$REF" \
  -V "$OUTDIR/germline_raw_indels.vcf" \
  --filter-expression "QD < 2.0 || FS > 200.0" \
  --filter-name "INDEL_Filter" \
  -O "$OUTDIR/germline_filtered_indels.vcf"

# Merge
gatk MergeVcfs \
  -I "$OUTDIR/germline_filtered_snps.vcf" \
  -I "$OUTDIR/germline_filtered_indels.vcf" \
  -O "$OUTDIR/germline_filtered_merged.vcf"

gatk IndexFeatureFile -I "$OUTDIR/germline_filtered_merged.vcf" || true

# Annotation with Funcotator (hg38)
gatk Funcotator \
  --variant "$OUTDIR/germline_filtered_merged.vcf" \
  --reference "$REF" \
  --ref-version hg38 \
  --data-sources-path "$FUNCOTATOR_DS" \
  --transcript-selection-mode CANONICAL \
  --output "$OUTDIR/germline_annotated.vcf" \
  --output-file-format VCF

echo "[✓] Germline pipeline + annotation done."
echo "     Outputs:"
echo "       - $OUTDIR/germline_filtered_merged.vcf"
echo "       - $OUTDIR/germline_annotated.vcf"
