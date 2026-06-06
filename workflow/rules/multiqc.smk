############################
# MultiQC - aggregate QC reports
############################

rule multiqc:
    input:
        expand("results/qc/fastqc/{sample}_R1.trimmed_fastqc.zip", sample=SAMPLES),
        expand("results/qc/fastp/{sample}.fastp.json",              sample=SAMPLES),
    output:
        "results/qc/multiqc/multiqc_report.html",
    log:   "logs/multiqc/multiqc.log"
    conda: "../envs/multiqc.yaml"
    shell:
        """
        multiqc results/qc/fastqc results/qc/fastp \
            --outdir results/qc/multiqc \
            --force \
            > {log} 2>&1
        """
