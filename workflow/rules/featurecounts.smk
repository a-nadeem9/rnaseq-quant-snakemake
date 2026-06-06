############################
# featureCounts - all BAMs at once => single combined matrix
# User-controllable params via config["featurecounts"]
############################

rule featurecounts:
    input:
        bams = expand("results/align/{sample}.sorted.bam", sample=SAMPLES),
        gtf  = config["annotation_gtf"],
    output:
        counts  = "results/counts/all_samples.counts.txt",
        summary = "results/counts/all_samples.counts.txt.summary",
    params:
        strand      = config["featurecounts"]["strand"],
        feature     = config["featurecounts"]["feature_type"],
        attribute   = config["featurecounts"]["attribute_type"],
        multi_map   = "-M" if config["featurecounts"]["count_multimapping"] else "",
        multi_ovl   = "-O" if config["featurecounts"]["count_multi_overlap"] else "",
        min_mapq    = config["featurecounts"]["min_mapping_quality"],
        extra       = config["featurecounts"]["extra_flags"],
    threads: DEFAULT_THREADS
    log:   "logs/featurecounts/featurecounts.log"
    conda: "../envs/subread.yaml"
    shell:
        """
        featureCounts \
            -T {threads} \
            -p -B -C \
            -s {params.strand} \
            -t {params.feature} \
            -g {params.attribute} \
            -Q {params.min_mapq} \
            {params.multi_map} \
            {params.multi_ovl} \
            {params.extra} \
            -a {input.gtf} \
            -o {output.counts} \
            {input.bams} \
            > {log} 2>&1
        """
