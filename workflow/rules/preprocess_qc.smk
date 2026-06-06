############################
# Fastp trimming & FastQC
############################

rule fastp:
    input:
        r1 = fq1,
        r2 = fq2,
    output:
        r1   = "results/trimmed/{sample}_R1.trimmed.fastq.gz",
        r2   = "results/trimmed/{sample}_R2.trimmed.fastq.gz",
        html = "results/qc/fastp/{sample}.fastp.html",
        json = "results/qc/fastp/{sample}.fastp.json",
    threads: DEFAULT_THREADS
    log:     "logs/fastp/{sample}.log"
    conda:   "../envs/fastp.yaml"
    shell:
        """
        fastp -i {input.r1} -I {input.r2} \
              -o {output.r1} -O {output.r2} \
              --thread {threads} \
              --html {output.html} --json {output.json} \
              > {log} 2>&1
        """


rule fastqc:
    input:
        r1 = "results/trimmed/{sample}_R1.trimmed.fastq.gz",
        r2 = "results/trimmed/{sample}_R2.trimmed.fastq.gz",
    output:
        html1 = "results/qc/fastqc/{sample}_R1.trimmed_fastqc.html",
        html2 = "results/qc/fastqc/{sample}_R2.trimmed_fastqc.html",
        zip1  = "results/qc/fastqc/{sample}_R1.trimmed_fastqc.zip",
        zip2  = "results/qc/fastqc/{sample}_R2.trimmed_fastqc.zip",
    threads: 2
    log:   "logs/fastqc/{sample}.log"
    conda: "../envs/fastqc.yaml"
    shell:
        """
        fastqc -t {threads} \
               -o results/qc/fastqc \
               {input.r1} {input.r2} \
               > {log} 2>&1
        """
