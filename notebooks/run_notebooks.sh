#!/bin/bash
#PBS -N notebooks
#PBS -A NCGD0011
#PBS -l select=1:ncpus=12:mem=48GB
#PBS -l walltime=01:00:00
#PBS -q casper
#PBS -j oe

module load conda
conda activate mom6-tools

CASE="b.e30_alpha08b.B1850C_LTso.ne30_t232_wgx3.328"
COMPSET=BLT1850 # BLT1850 or GIAF

# generate_toc.py
python generate_toc.py
# generate_intro.py
python generate_intro.py
# Run notebooks in parallel (they are independent); one log per notebook
NOTEBOOKS="ts_biases ts_levels moc pht mld bld transports equatorial ocean_stats enso aaiw_pv ssh sfc_velocity dwbc zonal_means"

printf '%s\n' $NOTEBOOKS | \
  xargs -P ${NCPUS:-4} -I{} sh -c 'papermill {}.ipynb {}.ipynb > logs_{}.txt 2>&1 && echo "OK   {}" || echo "FAIL {}"'

# build jupyter book
cd ../
jb build notebooks
cd notebooks
# send html to cgd server

umask 002
echo "Copying data to webext..."
ssh tungsten.cgd.ucar.edu "mkdir -p /project/diagnostics/external/${COMPSET}/$CASE/ocn/"
scp -r _build/html/* tungsten.cgd.ucar.edu:/project/diagnostics/external/${COMPSET}/$CASE/ocn/
echo "Modifying permissions on webext..."
ssh tungsten.cgd.ucar.edu "chmod -R 775 /project/diagnostics/external/${COMPSET}/$CASE/"
echo "Done with website creation and deployment!"

