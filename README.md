# l1-jet-id-jedinet

## Install environment

```bash
cd l1-jet-id-jedinet
conda env create -f environment.yml
conda activate hls4ml-l1jetid-gnn
```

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

## syntheiss

```bash
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_32_nbits_8 -R 8 -o SYN_RESULT_PI_NET_n32_p625_r8
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_16_nbits_8 -R 4 -o SYN_RESULT_PI_NET_n16_p50_r4
python synthesize.py -C --model model_QInteractionNetwork_NodeEdgeProj_Conv1D_nconst_8_nbits_8 -R 2 -o SYN_RESULT_PI_NET_n8_p50_r2
```
add -R for reuse factor  
add -B for build


## Citation

If you find our repository useful, please cite our work:

```{=latex}
@article{odagiu2024ultrafast,
  title={Ultrafast jet classification at the HL-LHC},
  author={Odagiu, Patrick and Que, Zhiqiang and Duarte, Javier and Haller, Johannes and Kasieczka, Gregor and Lobanov, Artur and Loncar, Vladimir and Luk, Wayne and Ngadiuba, Jennifer and Pierini, Maurizio and others},
  journal={Machine Learning: Science and Technology},
  volume={5},
  number={3},
  pages={035017},
  year={2024},
  publisher={IOP Publishing}
}
```

If you find our repository useful, please also consider to cite one of our papers about JEDI-net accelerator:

Z. Que, M. Loo, H. Fan, M. Blott, M. Pierini, A. Tapper, W. Luk. "LL-GNN: Low Latency Graph Neural Networks on FPGAs for Particle Detectors", *ACM Transactions on Embedded Computing Systems*, 2024.  
[PDF](https://arxiv.org/pdf/2209.14065.pdf)

Z. Que, M. Loo, H. Fan, M. Pierini, A. Tapper, W. Luk. "Optimizing graph Neural Networks for jet tagging in particle physics on FPGAs". In *2022 IEEE 32nd International Conference on Field Programmable Logic and Applications* (FPL). IEEE, 2022.  
[PDF](http://www.doc.ic.ac.uk/~zque/papers/22/fpl22zq.pdf)

Z. Que, M. Loo, W. Luk. "Reconfigurable Acceleration of Graph Neural Networks for Jet Identification in Particle Physics". In *2022 IEEE 4th International Conference on Artificial Intelligence Circuits and Systems* (AICAS) *(pp. 202-205)*. IEEE, 2022.  
[PDF](http://www.doc.ic.ac.uk/~zque/papers/22/aicas22zq.pdf)
