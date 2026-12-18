# Code for: Gastropod cell atlas reveals serpin-expressing haemocytes as an ancient signature of protostome innate immunity

Camilo Muñoz Schuler, Kaja Kostanjevec, David A. Salamanca-Diaz, Jordi Solana, Pooran S. Dewari, Tim P. Bean, Tim Regan, Samuel A. M Martin, Irene Cano, Rebecca N. Lopez-Anido, Jessica A. Goodheart, Molly L. Rivers, Victoria A. Sleight

This repository contains the code for the *Crepidula fornicata* embryonic to larval development single-cell atlas and the R code that draws the figures from them.

## Contents

| File | What it does |
|---|---|
| `1_atlas.Rmd` | Atlas UMAPs, feature UMAPs and marker gene heatmap |
| `2_subset.Rmd` | UMAP and dot plot of the haemocyte and excretory subset |
| `3_wgcna.Rmd` | Co-expression modules and module heatmap |
| `crefo_atlas.h5ad`, `crefo_atlas_scaled.h5ad`, `subset_reclustered.h5ad`, `results/counts_per_cluster.tsv` | Objects used for the figures |

## Sample names

`eorg` = early organogenesis, `lorg` = late organogenesis, `evel` = early veliger, `lvel` = late veliger.

## How to run

**To redraw the figures,** open and run the `.Rmd` files. They do not depend on each other. The objects they need are already included.

Figures are saved in `figures/`, and WGCNA tables in `wgcna_results/`.

## Which object each figure uses

| File | Section | Figure | Input | Expression values |
|---|---|---|---|---|
| `1_atlas.Rmd` | UMAP by library | 1A | `crefo_atlas.h5ad` | log-normalised |
| `1_atlas.Rmd` | UMAP by cluster | 1B | `crefo_atlas.h5ad` | log-normalised |
| `1_atlas.Rmd` | Feature UMAPs | 1D | `crefo_atlas.h5ad` | log-normalised |
| `1_atlas.Rmd` | Marker gene heatmap | 1C | `crefo_atlas_scaled.h5ad` | scaled |
| `2_subset.Rmd` | Subset UMAP | 5A | `subset_reclustered.h5ad` | scaled |
| `2_subset.Rmd` | Dot plot | 5B | `subset_reclustered.h5ad` | scaled |
| `3_wgcna.Rmd` | Module heatmap | S1 | `results/counts_per_cluster.tsv` | raw counts summed per cluster |

## Software versions

### R

R 4.5.1 on Windows 11, with RStudio 2025.09.1.

| Package | Version | Used for |
|---|---|---|
| Seurat | 5.5.1 | UMAPs, heatmap and dot plot |
| SeuratObject | 5.4.0 | Seurat objects |
| schard | 1.0.0 (GitHub, commit `4bd52b4`) | Reading `.h5ad` files |
| anndataR | 1.3.6 (GitHub, commit `14dcf11`) | Reading `.h5ad` files |
| rhdf5 | [FILL IN] | Reading `.h5ad` files |
| WGCNA | 1.74 | Co-expression modules |
| DESeq2 | 1.50.2 | Normalisation of the pseudobulk counts |
| ggplot2 | 4.0.3 | Figures |
| shadowtext | 0.1.6 | Cluster numbers on the UMAPs |
| pheatmap | 1.0.13 | Heatmaps of the modules |
| scales | 1.4.0 | Colour scales |
| RColorBrewer | 1.1-3 | Colours |
| data.table | 1.18.4 | Reading tables |
| reshape2 | 1.4.5 | Reshaping tables |
| openxlsx | [FILL IN] | Excel table of the modules |
| rmarkdown | 2.32 | Knitting the pages |
