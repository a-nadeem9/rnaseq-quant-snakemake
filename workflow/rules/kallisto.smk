############################
# Kallisto — split into index + quant (per professor feedback)
############################

rule kallisto_index:
    input:
        assembly = "results/de_novo/trinity/Trinity.fasta",
    output:
        index = "results/de_novo/kallisto_index/transcripts.idx",
    log:   "logs/kallisto/index.log"
    conda: "../envs/kallisto.yaml"
    shell:
        """
        kallisto index \
            -i {output.index} \
            {input.assembly} \
            > {log} 2>&1
        """


rule kallisto_quant:
    input:
        index = "results/de_novo/kallisto_index/transcripts.idx",
        r1    = "results/trimmed/{sample}_R1.trimmed.fastq.gz",
        r2    = "results/trimmed/{sample}_R2.trimmed.fastq.gz",
    output:
        abundance = "results/kallisto/{sample}/abundance.tsv",
        h5        = "results/kallisto/{sample}/abundance.h5",
        run_info  = "results/kallisto/{sample}/run_info.json",
    params:
        outdir = "results/kallisto/{sample}",
    threads: 4
    log:   "logs/kallisto/{sample}_quant.log"
    conda: "../envs/kallisto.yaml"
    shell:
        """
        kallisto quant \
            -i {input.index} \
            -t {threads} \
            -o {params.outdir} \
            {input.r1} {input.r2} \
            > {log} 2>&1
        """
