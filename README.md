# Whole Exome Sequencing Analysis of High-Grade Serous Ovarian Cancer (PRJNA360042)

## Project Overview

This project analyzes **Whole Exome Sequencing (WES)** data from **Project PRJNA360042**, which represents an exceptional responder case of **high-grade serous ovarian cancer (HGSOC)**.
The patient exhibited regression of certain metastatic lesions alongside progression of others, suggesting distinct immune microenvironments across metastases.

Using **somatic** and **germline variant calling pipelines**, this analysis aims to identify and annotate key variants that may contribute to tumor heterogeneity, immune evasion, and therapeutic response.

---

##  Sample Information

| Sample ID      | Type   | Description                                         |
| -------------- | ------ | --------------------------------------------------- |
| **SRR5141044** | Tumor  | High-grade serous ovarian cancer metastasis (liver) |
| **SRR5141045** | Normal | Matched normal tissue (control)                     |

Sequencing Platform: *Illumina HiSeq 2500*
Read Type: *Paired-end WES reads (2 × 100 bp)*
Reference Genome: *NCBI RefSeq GRCh38.p14 (GCF_000001405.40)*

---

##  Analytical Approach

Two primary variant discovery workflows were performed:

### 1. Somatic Variant Calling (Tumor–Normal Paired)

* **Alignment:** BWA-MEM
* **Post-processing:** Samtools sorting, Picard MarkDuplicates
* **Variant Calling:** GATK Mutect2
* **Filtering:** GATK FilterMutectCalls
* **Annotation:** Ensembl VEP and Funcotator
* **Visualization:** Custom Python-based VCF analyzer (plots & summary tables)

### 2. Germline Variant Calling

* **Alignment & Preprocessing:** BWA-MEM + MarkDuplicates
* **Variant Calling:** GATK HaplotypeCaller → GVCF
* **Joint Genotyping:** GATK GenotypeGVCFs
* **Variant Filtering:** GATK VariantFiltration
* **Annotation:** Ensembl VEP
* **Visualization:** VCF analyzer module (gene-level and Ti/Tv analysis)

---

##  Environment Setup (Reproducibility)

This analysis was performed in a **Conda-managed environment** named `dna_variantcalling`.

### 1. Clone this repository

```bash
git https://github.com/swaroop1414/wes-variant-pipeline.git
```

### 2. Create the environment

```bash
conda env create -f environment.yml
conda activate dna_variantcalling
```

### 3. Required dependencies (included in environment.yml)

* GATK 4.6.2.0
* BWA 0.7.17
* Samtools 1.20
* Picard 3.4
* bcftools 1.18
* Python 3.10

  * pandas, matplotlib, seaborn
  * pyvcf, biopython
  * multiqc, fastqc

---

##  How to Reproduce

Once your environment is active and input files are placed in the working directory:

```bash
# For Somatic Variant Calling
bash scripts/run_somatic_pipeline.sh

# For Germline Variant Calling
bash scripts/run_germline_pipeline.sh
```

(These scripts will be added later in `scripts/` and will reproduce the complete analysis from raw FASTQ to annotated VCF.)

---

## Results Overview

### Somatic Variant Summary

* **Ti/Tv Ratio:** 1.13
* **Top Mutated Genes:** *PDZD4, EIF3FP1, DNAH3, PCOLCE, DUX4L50, EIF4G3, MECP2, COL6A1, ADA2*
* **Dominant Coding Effects:** *Inframe deletions (27%), frameshift variants (20%), synonymous variants (17%)*
* **Interpretation:** Mutations suggest potential alterations in extracellular matrix remodeling, protein translation, and transcription regulation — processes tied to tumor progression and immune heterogeneity.

### Germline Variant Summary

* **Ti/Tv Ratio:** 2.29
* **Top Mutated Genes:** *Y_RNA, RBFOX1, CSMD1, LRP1B, MUC3A, CDH13, SYNE1, FRMD4A, RYR2*
* **Dominant Variant Types:** *Synonymous (56%), missense (41%), intron variants (54%)*
* **Interpretation:** Enrichment of variants in large structural and mucin-related genes indicates inherited genomic complexity potentially influencing immune recognition and tumor evolution.

---

##  Project Structure

```
wes_variant_analysis/
├── fastqc_reports/
├── results/
│   ├── somatic_variants/
│   └── germline_variants/
├── vizualisation/
│   ├── somatic_variants/
│   └── germline_variants/
├── scripts/
│   ├── run_somatic_pipeline.sh  # (to be added)
│   └── run_germline_pipeline.sh # (to be added)
├── docs/
│   ├── somatic_pipeline.md
│   └── germline_pipeline.md
└── environment.yml
```



## 👤 Author

**Swaroop Bhat**
MSc Bioinformatics | Garden City University, Bengaluru
Focus: Data Science and Computational Genomics

---

## 🧾 License

This repository is released under the **MIT License**.
You are free to use and modify with proper attribution.
