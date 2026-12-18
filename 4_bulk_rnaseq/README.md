# Bulk RNA-seq: haemocytes vs mantle

Differential expression (DESeq2) between haemocytes (hem) and mantle (man) in five molluscs. Positive log2FC = upregulated in haemocytes.

| Script | Species | Comparison | Samples (hem vs man) |
|---|---|---|---|
| `deseq2_crefo.R` | *Crepidula fornicata* | haemocytes vs mantle | 4 vs 3 |
| `deseq2_biogl.R` | *Biomphalaria glabrata* | haemocytes vs mantle | 3 vs 1 |
| `deseq2_maggi.R` | *Magallana gigas* | haemocytes vs mantle | 3 vs 3 |
| `deseq2_mizye.R` | *Mizuhopecten yessoensis* | haemocytes vs mantle | 2 vs 3 |
| `deseq2_teggr.R` | *Tegillarca granosa* | haemocytes vs mantle | 3 vs 3 |

`deseq2_crefo.R` also produces the volcano plot shown in the paper Fig. 2d. The other scripts produce the differential expression gene lists from Supplementary File S6.

The input files (RSEM gene-level results, `.genes.results`) are in `bulk_rnaseq_inputs.zip` in the [v1.0 release](../../releases/tag/v1.0). Download it and unzip it in this folder, so the five `*_deseq2_input` folders are in the same directory as the scripts.

## Running

Set the working directory to this folder and run each script. The outputs are written to this folder:

- `*_all_genes.csv/.xlsx` – all tested genes
- `*_significant_DEGs.csv/.xlsx` – genes with FDR < 0.05 and |log2FC| ≥ 2
