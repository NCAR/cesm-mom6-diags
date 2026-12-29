#!/bin/bash
#PBS -N sfc_velocity
#PBS -A NCGD0011
#PBS -l select=1:ncpus=1:mem=16GB
#PBS -l walltime=01:00:00
#PBS -q casper
#PBS -j oe

module load conda
conda activate mom6-tools

mom6-tools_sfc_velocity diag_config.yml -nw 6
