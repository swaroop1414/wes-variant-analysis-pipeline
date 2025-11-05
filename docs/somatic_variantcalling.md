# Somatic Variant Analysis and Interpretation

## Overview

This section interprets the results obtained from the **somatic variant calling** workflow performed on **tumor (SRR5141044)** and **matched normal (SRR5141045)** WES data.
After variant calling, filtering, and annotation (via VEP), results were visualized using Python scripts to summarize **mutational patterns**, **functional impacts**, and **gene-level distributions**.

---

## Summary of Somatic Variant Findings

| Metric                                | Observation                                                                   |
| ------------------------------------- | ----------------------------------------------------------------------------- |
| Total Variants                        | ~11,000 filtered somatic variants                                             |
| Transition/Transversion (Ti/Tv) Ratio | **1.13**                                                                      |
| Dominant Coding Effects               | Inframe deletions (27%), frameshift variants (20%), synonymous variants (17%) |
| Top Mutated Genes                     | *PDZD4, EIF3FP1, DNAH3, PCOLCE, DUX4L50, EIF4G3, MECP2, COL6A1, ADA2*         |
| Predominant Consequences              | *Intron and upstream gene variants*                                           |
| Chromosomes with Most Variants        | Chr1, Chr2, Chr7, Chr10, Chr15                                                |

---

## Interpretation of Results

### 1. Transition/Transversion Ratio

The **Ti/Tv ratio of 1.13** suggests a relatively high proportion of **transversions**, which is characteristic of **tumor-specific mutational processes** rather than normal germline variation.
Such skewed ratios often reflect **genomic instability** or **DNA repair deficiencies** typical in aggressive cancers like ovarian carcinoma.

---

### 2. Functional Variant Types

A substantial proportion of variants were **frameshift** and **inframe deletions**, indicating possible **loss-of-function (LoF)** mutations that can truncate or alter protein domains.
These variants may drive **tumor progression** or **immune escape** by disrupting key regulatory proteins.

| Variant Type                   | Potential Impact                                  |
| ------------------------------ | ------------------------------------------------- |
| Frameshift & Inframe Deletions | May inactivate tumor suppressor genes             |
| Synonymous Variants            | Likely neutral but may affect splicing efficiency |
| Upstream/Downstream Variants   | Could alter promoter or enhancer activity         |
| Stop-gained Variants           | Introduce premature termination codons            |

---

### 3. Gene-Level Insights

The **top 25 mutated genes** highlight several biologically relevant candidates:

| Gene                  | Biological Role / Relevance                                                                                  |
| --------------------- | ------------------------------------------------------------------------------------------------------------ |
| **PDZD4**             | Involved in protein scaffolding; previously linked with epithelial cell polarity                             |
| **EIF3FP1 & EIF4G3**  | Key players in mRNA translation initiation; alterations may affect protein synthesis regulation              |
| **DUX4L50 / DUX4L16** | Homeobox gene family members implicated in transcriptional regulation; may contribute to oncogenic signaling |
| **COL6A1 / PCOLCE**   | Extracellular matrix proteins linked to invasion and metastasis in ovarian tumors                            |
| **ADA2**              | Regulates immune signaling; mutations can modulate tumor immune microenvironment                             |
| **MECP2**             | DNA methylation regulator potentially involved in epigenetic reprogramming during tumor evolution            |

These genes collectively indicate **disruption of transcriptional control, ECM remodeling, and immune regulation**, all of which are central to tumor heterogeneity and metastasis.

---

### 4. Chromosomal Distribution

The **variants per chromosome** plot revealed enrichment in:

* **Chromosome 1** (largest human chromosome; gene-rich regions)
* **Chromosome 2 and 7**, which host multiple cancer-associated genes (e.g., *PCOLCE*, *EIF3FP1*).

This non-uniform distribution underscores possible **hotspots of mutational burden**, aligning with prior reports on ovarian carcinoma genomes.

---

## Biological Implications

The combined variant profile suggests:

* **Immune microenvironment heterogeneity** within the tumor, consistent with the case’s clinical observation.
* **Distinct subclones** may be undergoing independent mutational evolution, leading to both **responsive** and **resistant lesions**.
* The presence of **translation-related mutations (EIF3FP1, EIF4G3)** implies altered protein synthesis that could influence **antigen presentation** and **immune evasion**.

---

## Summary Statement

This somatic WES analysis uncovered a diverse landscape of mutations involving **structural, translational, and regulatory genes**.
The results provide molecular evidence for **multi-clonal evolution** and **immune-mediated selection**, offering potential leads for understanding **tumor regression and progression** within the same individual.


