# Reproducing single-cell RNA-seq analyses from the HuPSA prostate cancer atlas

Mentored research project (University of Kentucky, remote) under Dr. Chi Wang
and Dr. Jinpeng Liu. The goal was to reproduce and extend core single-cell
RNA-seq analyses from the Human Prostate Single-cell Atlas (HuPSA), as a first
step toward larger cross-dataset work in the lab.

## Background
HuPSA is an integrated atlas combining scRNA-seq from multiple prostate cancer
studies (368,831 cells across 74 samples), built to characterize known and
novel cell populations in prostate tissue. It was published in:

> Cheng S, Li L, Yeh Y, Shi Y, Franco O, Corey E, Yu X.
> *Unveiling novel double-negative prostate cancer subtypes through single-cell
> RNA sequencing analysis.* npj Precision Oncology, 2024.

## Data
HuPSA is publicly available in Seurat V5 format on figshare (linked from the
paper above). Raw data files are **not** included in this repository.

## What I did
1. Set up an R/Seurat V5 environment and loaded the HuPSA object.
2. Subset the atlas into cancer vs. normal groups.
3. Recomputed UMAP embeddings for the subsets.
4. Generated DotPlots and Violin plots for key marker genes to identify the
   major cell populations.

## My interpretation of the results

Using the marker genes described in the HuPSA paper, I was able to recover the
main cell populations in my reproduced figures. The luminal epithelial cells
were identified by expression of AR, FOXA1, HOXB13, and NKX3-1, while the basal
populations were marked by KRT5, KRT14, and TP63. The double-negative KRT7
population stood out through high KRT7 and S100-family expression with low
canonical basal markers, consistent with the novel subtype the paper reports.

## A note on scale
The full atlas is large. The human (HuPSA) analysis exceeded my laptop's memory
limit during the heaviest steps, so I moved the work to a desktop with more RAM
to complete it — a practical lesson in matching compute resources to dataset size.

## Skills demonstrated
Seurat V5, subsetting and re-clustering, UMAP, DotPlot / VlnPlot / FeaturePlot,
marker-gene interpretation, and working with large single-cell objects.

## Scope and credit
This repository reproduces published figures for learning purposes, as part of
ongoing mentored research. Analysis by Sehun Park under the guidance of
Dr. Chi Wang and Dr. Jinpeng Liu. Atlas and biology from Cheng et al. (2024).
Tools: R, Seurat.

## Repository contents
- `HuPSA_analysis.R` — the analysis script
- `figures/` — output figures (UMAP, DotPlots, Violin plots)
