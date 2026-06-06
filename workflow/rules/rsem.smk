############################
# RSEM — split into index + quant (per professor feedback)
# Track the RSEM/Bowtie2 reference files needed by downstream quantification.
############################

rule rsem_index:
    input:
        assembly       = "results/de_novo/trinity/Trinity.fasta",
        gene_trans_map = "results/de_novo/trinity/Trinity.fasta.gene_trans_map",
    output:
        grp  = "results/de_novo/rsem_ref/trinity.grp",
        ti   = "results/de_novo/rsem_ref/trinity.ti",
        seq  = "results/de_novo/rsem_ref/trinity.seq",
        bt2_1 = "results/de_novo/rsem_ref/trinity.1.bt2",
        bt2_2 = "results/de_novo/rsem_ref/trinity.2.bt2",
        bt2_3 = "results/de_novo/rsem_ref/trinity.3.bt2",
        bt2_4 = "results/de_novo/rsem_ref/trinity.4.bt2",
        bt2_r1 = "results/de_novo/rsem_ref/trinity.rev.1.bt2",
        bt2_r2 = "results/de_novo/rsem_ref/trinity.rev.2.bt2",
    params:
        prefix = "results/de_novo/rsem_ref/trinity",
    log:   "logs/rsem/index.log"
    conda: "../envs/rsem.yaml"
    shell:
        """
        rsem-prepare-reference \
            --transcript-to-gene-map {input.gene_trans_map} \
            --bowtie2 \
            {input.assembly} \
            {params.prefix} \
            > {log} 2>&1
        """


rule rsem_quant:
    input:
        r1    = "results/trimmed/{sample}_R1.trimmed.fastq.gz",
        r2    = "results/trimmed/{sample}_R2.trimmed.fastq.gz",
        # depend on index files to ensure index is built first
        grp   = "results/de_novo/rsem_ref/trinity.grp",
        ti    = "results/de_novo/rsem_ref/trinity.ti",
    output:
        genes      = "results/rsem/{sample}.genes.results",
        isoforms   = "results/rsem/{sample}.isoforms.results",
        stats      = "results/rsem/{sample}.stat/{sample}.cnt",
    params:
        ref_prefix = "results/de_novo/rsem_ref/trinity",
        out_prefix = "results/rsem/{sample}",
    threads: 4
    log:   "logs/rsem/{sample}_quant.log"
    conda: "../envs/rsem.yaml"
    shell:
        """
        rsem-calculate-expression \
            --bowtie2 \
            --paired-end \
            --num-threads {threads} \
            {input.r1} {input.r2} \
            {params.ref_prefix} \
            {params.out_prefix} \
            > {log} 2>&1
        """
