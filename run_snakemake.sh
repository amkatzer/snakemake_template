#!/bin/bash
#SBATCH --job-name=snakemake
#SBATCH --time=10-00:00:00
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=5GB
#SBATCH --output=snakemake_%j.log

module load snakemake

sbcmd="sbatch --cpus-per-task={threads} --mem={resources.mem_mb}"
sbcmd+=" --time={resources.runtime} --partition={resources.partition}"
sbcmd+=" --out=logs/slurm-%j.out"

snakemake -pr --keep-going --local-cores $SLURM_CPUS_PER_TASK \
    --jobs 50 --cluster "$sbcmd" --max-jobs-per-second 1 --max-status-checks-per-second 0.01 \
    --latency-wait 120 JOB_NAME