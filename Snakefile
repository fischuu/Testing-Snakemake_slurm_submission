rule all:
    input:
        "done.txt"

rule dummy_wait:
    output:
        "done.txt"
    params:
        fail_at_sec = 20  # Set to the second at which to simulate failure, or None
    resources:
        runtime = 5,
        slurm_partition = "small",
        cpus_per_task = 1,
        gres = "nvme:0",
        attempt=lambda wildcards, attempt: attempt,
    retries: 5
    log: "log_file.txt"
    shell:
        """
        echo "Starting dummy 1-minute loop..." > {log}.{resources.attempt}
        for sec in {{10..60..10}}; do
            echo "Elapsed: $sec seconds" >> {log}.{resources.attempt}
            if [ "{params.fail_at_sec}" = "$sec" ]; then
                if [ {resources.attempt} = 1 ]; then
                  echo "Simulated error at $sec seconds on attempt {resources.attempt}!" >> {log}.{resources.attempt}
                  ls --someUnknownFlag
                fi
            fi
            sleep 10
        done
        echo "Done waiting!" > {output}
        """
