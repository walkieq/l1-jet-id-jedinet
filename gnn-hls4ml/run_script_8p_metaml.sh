



python train_kfold.py -nmax 8  -De  6 -NL 1 -SE 2 -SN 4 -SG 1024 -p_en 1 -p_rate 0.50 -epochs 600 -patience 40 -batch 128
python train_kfold.py -nmax 8  -De  6 -NL 1 -SE 2 -SN 4 -SG 1024 -p_en 1 -p_rate 0.75 -epochs 600 -patience 40 -batch 128


python train_kfold_single.py -nmax 8  -De  6 -NL 1 -SE 2 -SN 4 -SG 1024 -p_en 1 -p_rate 0.688 -epochs 600 -patience 40 -batch 128
python train_kfold_single.py -nmax 8  -De  6 -NL 1 -SE 2 -SN 4 -SG 1024 -p_en 1 -p_rate 0.625 -epochs 600 -patience 40 -batch 128
