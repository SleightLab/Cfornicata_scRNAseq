# *Crepidula fornicata* organogenesis and larval development single-cell atlas

## Repository structure

| Folder | Contents |
|---|---|
| `1_scanpy_processing/` | Jupyter notebook with the Scanpy pipeline (QC, normalisation, clustering, UMAP, PAGA and haemocyte/excretory subset), including software versions |
| `2_r_figures/` | R Markdown files that produce the figures (atlas, subset and WGCNA), plus software versions |
| `3_serpin_tree/` | Serpin protein alignment and IQ-TREE tree files used for the phylogeny |

## Processed objects

The processed single-cell objects required to produce the R figures are available in [v1.0 release](../../releases/tag/v1.0). Download `atlas_objects.zip` from the [v1.0 release](../../releases/tag/v1.0) and use them with the R Markdown files in `2_r_figures/`.
