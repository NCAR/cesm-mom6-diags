#!/bin/bash
#PBS -N drift_sigma2
#PBS -A NCGD0011
#PBS -l select=1:ncpus=1:mem=15GB
#PBS -l walltime=02:00:00
#PBS -q casper
#PBS -j oe

module load conda
conda activate mom6-tools

mom6-tools_drift diag_config.yml sigma2 --drift --rms -nw 12
