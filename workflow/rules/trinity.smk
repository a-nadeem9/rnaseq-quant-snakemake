############################
# Trinity — joint de novo assembly from ALL merged reads
# Finalizes Trinity.tmp.fasta when Trinity exits without expected filenames.
############################

rule trinity:
    input:
        r1 = "results/de_novo/merged/all_samples_R1.fastq.gz",
        r2 = "results/de_novo/merged/all_samples_R2.fastq.gz",
    output:
        assembly      = "results/de_novo/trinity/Trinity.fasta",
        gene_trans_map = "results/de_novo/trinity/Trinity.fasta.gene_trans_map",
    threads: 8
    params:
        max_memory = config.get("trinity_max_memory", "10G"),
        outdir     = "results/de_novo/trinity",
    log:   "logs/trinity/trinity.log"
    conda: "../envs/trinity.yaml"
    shell:
        """
        if [ ! -s {output.assembly} ]; then
            if [ -s {params.outdir}/Trinity.tmp.fasta ] && [ -e {params.outdir}/recursive_trinity.cmds.completed ]; then
                cp {params.outdir}/Trinity.tmp.fasta {output.assembly}
            else
                Trinity --seqType fq \
                       --left {input.r1} \
                       --right {input.r2} \
                       --max_memory {params.max_memory} \
                       --CPU {threads} \
                       --output {params.outdir} \
                       > {log} 2>&1

                if [ ! -s {output.assembly} ] && [ -s {params.outdir}/Trinity.tmp.fasta ] && [ -e {params.outdir}/recursive_trinity.cmds.completed ]; then
                    cp {params.outdir}/Trinity.tmp.fasta {output.assembly}
                fi
            fi
        fi

        if [ ! -s {output.gene_trans_map} ]; then
            awk '/^>/{{id=$1; sub(/^>/, "", id); gene=id; sub(/_i[0-9]+$/, "", gene); print gene "\\t" id}}' \
                {output.assembly} > {output.gene_trans_map}
        fi

        test -s {output.assembly}
        test -s {output.gene_trans_map}
        """
