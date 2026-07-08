#!/bin/bash
#SBATCH --job-name=LCDM_Omegak
#SBATCH --time=03-00:00
#SBATCH --nodes=1
#SBATCH --ntasks=4
#SBATCH --cpus-per-task=4
#SBATCH --partition=medium 
#SBATCH --array=1-3
#SBATCH --output=/home/paulamachado/cocoa/Cocoa/projects/LCDM_Omegak/%x_%A_%a.out
#SBATCH --error=/home/paulamachado/cocoa/Cocoa/projects/LCDM_Omegak/%x_%A_%a.err
#SBATCH --mail-user=pas.machado@unesp.br
#SBATCH --mail-type=ALL

ulimit -l unlimited

echo "Job started on $(hostname) at $(date)"

cd /home/paulamachado/cocoa/Cocoa || exit 1

source /home/paulamachado/miniconda3/etc/profile.d/conda.sh
conda activate cocoa

export COBAYA_PACKAGES_PATH=/home/paulamachado/cobaya_packages
export OMP_PROC_BIND=close
export OMP_PLACES=threads
export OMP_NUM_THREADS=${SLURM_CPUS_PER_TASK}
export MKL_NUM_THREADS=${SLURM_CPUS_PER_TASK}
export OPENBLAS_NUM_THREADS=${SLURM_CPUS_PER_TASK}
export NUMEXPR_NUM_THREADS=${SLURM_CPUS_PER_TASK}
export COBAYA_USE_FILE_LOCKING=False


case ${SLURM_ARRAY_TASK_ID} in
  1) YAML="MCMC_CMB.yaml" ;;
  2) YAML="MCMC_DESI.yaml" ;;
  3) YAML="MCMC_DESI_CMB.yaml" ;;
 esac


echo "Running ${YAML}"


mpirun -n 4 cobaya-run /home/paulamachado/cocoa/Cocoa/projects/LCDM_Omegak/${YAML} -r

echo "Job ended at $(date)"
