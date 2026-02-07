#!/bin/sh 


### General LSF options 
[...] refer to official HPC guide
### -- end of LSF options --

# Load environment variables
source ./.env


# Create job_out if it is not present
if [[ ! -d ${REPO}/job_out ]]; then
	mkdir ${REPO}/job_out
fi


date=$(date +%Y%m%d_%H%M)
mkdir ${REPO}/runs/train/${date}


# Activate venv
module load python3/3.12.4
module load cuda/12.4
source ${REPO}/venv/bin/activate



# run training
python3 src/vae/vae_bernoulli.py train --device cuda
