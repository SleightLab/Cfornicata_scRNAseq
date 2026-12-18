# *Crepidula fornicata* organogenesis and larval development single-cell atlas

## Repository structure

| Folder | Contents |
|---|---|
| `1_scanpy_processing/` | Jupyter notebook with the Scanpy pipeline (QC, normalisation, clustering, UMAP, PAGA and haemocyte/excretory subset), including software versions |
| `2_r_figures/` | R Markdown files that produce the figures (atlas, subset and WGCNA), plus software versions |
| `3_serpin_tree/` | Serpin protein alignment and IQ-TREE tree files used for the phylogeny |
| `4_bulk_rnaseq/` | R scripts for the differential expression analysis (DESeq2) between haemocytes and mantle in five molluscs |

## Processed objects and matrices

The processed single-cell objects required to produce the R figures are available in [v1.0 release](../../releases/tag/v1.0). Download `atlas_objects.zip` from the [v1.0 release](../../releases/tag/v1.0) and use them with the R Markdown files in `2_r_figures/`. The gene expression matrices objects required by DESeq2 are available in [v1.0 release](../../releases/tag/v1.0). Download `bulk_rnaseq_inputs.zip` from the [v1.0 release](../../releases/tag/v1.0) and use them with R scripts in `4_bulk_rnaseq/`.
