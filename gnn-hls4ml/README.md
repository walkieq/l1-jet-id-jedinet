# l1-jet-id-gnn

# non kfolding training

## Prepare the dataset
```bash
python create_dataset.py
```
It create two .npy files with 150 particles. 

## Train models
```bash
python train.py -nmax 16 -De 8 -NL 0 -SE 0
```
This scrip trains a model using 16 particles. The De is 8. The hidden number of layer for MLP_e is 0 so that the scale_e is unnecessary. 


# syntheiss

```bash
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_32_nbits_8 -o SYN_RESULT_PI_NET_n32
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_16_nbits_8 -o SYN_RESULT_PI_NET_n16
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_8_nbits_8 -o SYN_RESULT_PI_NET_n8
```
add -B for build

