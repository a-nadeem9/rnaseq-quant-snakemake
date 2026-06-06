############################
# Merge reads - concatenate ALL samples into one R1 and one R2
# This produces a single pair of files for joint Trinity assembly
############################

rule merge_reads:
    input:
        r1 = expand("results/trimmed/{sample}_R1.trimmed.fastq.gz", sample=SAMPLES),
        r2 = expand("results/trimmed/{sample}_R2.trimmed.fastq.gz", sample=SAMPLES),
    output:
        merged_r1 = "results/de_novo/merged/all_samples_R1.fastq.gz",
        merged_r2 = "results/de_novo/merged/all_samples_R2.fastq.gz",
    log: "logs/merge_reads/merge.log"
    shell:
        """
        cat {input.r1} > {output.merged_r1} 2> {log}
        cat {input.r2} >> {output.merged_r2} 2>> {log}
        echo "Merged $(echo {input.r1} | wc -w) R1 files and $(echo {input.r2} | wc -w) R2 files" >> {log}
        """
