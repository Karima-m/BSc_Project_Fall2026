#!/bin/bash

#SBATCH --job-name=relik-weights        # Job name
#SBATCH --output=relik.%j.out           # Name of output file (%j is job ID)
#SBATCH --error=relik.%j.err            # Error file
#SBATCH --cpus-per-task=4               # Number of CPU cores per task
#SBATCH --mem=48G                       # Memory
#SBATCH --gres=gpu:1                    # request one GPU
#SBATCH --time=12:00:00                 # Run time (hh:mm:ss)
#SBATCH --partition=scavenge			# Specifies the partition (queue) to submit the job to
#SBATCH --mail-type=BEGIN,END,FAIL		# E-mail when status changes

# Prints the name of the node (computer) where the job is running.
echo "Running on $(hostname):" 

module load Anaconda3/2024.02-1
eval "$(conda shell.bash hook)"
conda activate BP
export PATH=~/.conda/envs/BP/bin:$PATH

# Move to folder
cd ~/hpc_relik/

python napoleon_base_in.py
python napoleon_base_out.py
python napoleon_cie_in.py
python napoleon_cie_out.py
