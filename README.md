 ## Pipeline overview

![RNA-seq Snakemake workflow](pipeline_overview.png)

## Outputs

Outputs are collected under `results/`

| Path | Branch | Description |
|------|--------|-------------|
| `results/counts/all_samples.counts.txt` | reference | Combined gene-level count matrix (all samples) |
| `results/rsem/{sample}.genes.results` | de novo | Gene expression estimates per sample |
| `results/kallisto/{sample}/abundance.tsv` | de novo | Transcript abundances per sample |
| `results/qc/multiqc/multiqc_report.html` | both | Aggregated QC summary |
| `results/qc/fastp/{sample}.fastp.html` | both | Per-sample trimming report |
