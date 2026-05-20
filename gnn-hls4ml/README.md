# l1-jet-id-gnn

# Install environment

```bash
conda env create -f environment.yml
conda activate hls4ml-l1jetid-gnn
```

# non kfolding training

## Prepare the dataset
```bash
python create_dataset.py
```
It create two .npy files with 150 particles. 

## Train models
```bash
python train_kfold_single.py -nmax 16 -De 8 -NL 0 -SE 0
```
This scrip trains a model using 16 particles. The De is 8. The hidden number of layer for MLP_e is 0 so that the scale_e is unnecessary. 


# syntheiss

```bash
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_32_nbits_8 -R 8 -o SYN_RESULT_PI_NET_n32_p625_r8
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_16_nbits_8 -R 4 -o SYN_RESULT_PI_NET_n16_p50_r4
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_8_nbits_8 -R 2 -o SYN_RESULT_PI_NET_n8_p50_r2
```
add -R for reuse factor  
add -B for build

