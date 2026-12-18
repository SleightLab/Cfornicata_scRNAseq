# Tegillarca granosa: DESeq2, haemocytes (hem) vs mantle (man)
# SRA run accessions are in the sample names

library(tximport)
library(DESeq2)
library(dplyr)
library(openxlsx)

samples <- data.frame(
  sample    = c("teggr_man1", "teggr_man2", "teggr_man3",
                "teggr_hem1", "teggr_hem2", "teggr_hem3"),
  file      = c("man1", "man2", "man3", "hem1", "hem2", "hem3"),
  condition = factor(c("man", "man", "man", "hem", "hem", "hem"), levels = c("man", "hem"))
)
rownames(samples) <- samples$sample

# Import RSEM gene counts
files <- file.path("teggr_deseq2_input", paste0(samples$file, ".genes.results"))
names(files) <- samples$sample
txi <- tximport(files, type = "rsem", txIn = FALSE, txOut = FALSE)
txi$length[txi$length == 0] <- 1

# Differential expression
dds <- DESeqDataSetFromTximport(txi, colData = samples, design = ~ condition)
dds <- dds[rowSums(counts(dds)) >= 10, ]
dds <- DESeq(dds)
res <- results(dds, contrast = c("condition", "hem", "man"), alpha = 0.05)
res <- res[order(res$padj), ]

res_df <- as.data.frame(res)
res_df$gene <- rownames(res_df)
res_df <- dplyr::select(res_df, gene, everything())

# Significant DEGs (padj < 0.05, |log2FC| >= 2)
sig_DEGs <- res_df %>%
  filter(!is.na(padj), padj < 0.05, abs(log2FoldChange) >= 2) %>%
  mutate(regulation = ifelse(log2FoldChange > 0, "Upregulated_in_hem", "Upregulated_in_man"))

# Save
write.csv(res_df, "teggr_RSEM_DESeq2_hem_vs_man_all_genes.csv", row.names = FALSE)
write.xlsx(res_df, "teggr_RSEM_DESeq2_hem_vs_man_all_genes.xlsx", rowNames = FALSE)
write.csv(sig_DEGs, "teggr_RSEM_DESeq2_hem_vs_man_significant_DEGs.csv", row.names = FALSE)
write.xlsx(sig_DEGs, "teggr_RSEM_DESeq2_hem_vs_man_significant_DEGs.xlsx", rowNames = FALSE)
