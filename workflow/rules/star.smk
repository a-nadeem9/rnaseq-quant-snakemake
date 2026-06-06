############################
# STAR index + alignment
# (merged into one file per professor feedback)
############################

rule star_index:
    input:
        fasta = config["genome_fasta"],
        gtf   = config["annotation_gtf"],
    output:
        directory(config["star_index_dir"]),
    threads: DEFAULT_THREADS
    params:
        overhang        = int(config["read_length"]) - 1,
        sa_index_nbases = config.get("genomeSAindexNbases", 11),
    log:   "logs/star/index.log"
    conda: "../envs/star.yaml"
    shell:
        """
        STAR --runThreadN {threads} \
             --runMode genomeGenerate \
             --genomeDir {output} \
             --genomeFastaFiles {input.fasta} \
             --sjdbGTFfile {input.gtf} \
             --sjdbOverhang {params.overhang} \
             --genomeSAindexNbases {params.sa_index_nbases} \
             > {log} 2>&1
        """


rule star_align:
    input:
        index = config["star_index_dir"],
        r1    = "results/trimmed/{sample}_R1.trimmed.fastq.gz",
        r2    = "results/trimmed/{sample}_R2.trimmed.fastq.gz",
    output:
        bam = "results/align/{sample}.sorted.bam",
    threads: DEFAULT_THREADS
    log:   "logs/star/{sample}_align.log"
    conda: "../envs/star.yaml"
    shell:
        """
        STAR --runThreadN {threads} \
             --genomeDir {input.index} \
             --readFilesIn {input.r1} {input.r2} \
             --readFilesCommand zcat \
             --outSAMtype BAM SortedByCoordinate \
             --outFileNamePrefix results/align/{wildcards.sample}. \
             > {log} 2>&1

        mv results/align/{wildcards.sample}.Aligned.sortedByCoord.out.bam {output.bam}
        """
