# Testing-Snakemake_slurm_submission

I have a problem that a submitted slurm script does not rterminate, although I run an exit 1 command.
I want to test, if the problem is the execution script or not, so I test it as a local script, then
with the cluster generic and then with the slurm execution script.

# Running it locally
module load snakemake/8.25.3
#snakemake -j 1
#snakemake --profile profiles/generic
snakemake --profile profiles/slurm
