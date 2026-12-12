#!/bin/bash

#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno04/lab-git
#SBATCH --ntasks=4


srun -n 1 bash file-cut.sh Sample1.fastq &
srun -n 1 bash file-cut.sh Sample2.fastq &
srun -n 1 bash file-cut.sh Sample3.fastq &
srun -n 1 bash file-cut.sh Sample4.fastq &

wait
