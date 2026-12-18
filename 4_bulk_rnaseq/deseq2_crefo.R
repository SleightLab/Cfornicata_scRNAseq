# Crepidula fornicata: DESeq2, haemocytes (hem) vs mantle (man), and volcano plot

library(tximport)
library(DESeq2)
library(dplyr)
library(openxlsx)
library(ggplot2)

samples <- data.frame(
  sample    = c("crefo_man1", "crefo_man2", "crefo_man3",
                "crefo_hem1", "crefo_hem2", "crefo_hem3", "crefo_hem4"),
  condition = factor(c("man", "man", "man", "hem", "hem", "hem", "hem"),
                     levels = c("man", "hem"))
)
rownames(samples) <- samples$sample

# Import RSEM gene counts
files <- file.path("crefo_deseq2_input", paste0(samples$sample, ".genes.results"))
names(files) <- samples$sample
txi <- tximport(files, type = "rsem", txOut = FALSE)

# Differential expression
dds <- DESeqDataSetFromTximport(txi, colData = samples, design = ~ condition)
dds <- dds[rowSums(counts(dds)) > 1, ]
dds <- DESeq(dds)
res <- results(dds)
summary(res)

# QC plots
plotMA(res, main = "MA plot", ylim = c(-5, 5))
rld <- rlog(dds, blind = TRUE)
plotPCA(rld, intgroup = "condition")

# Significant DEGs (padj < 0.05, |log2FC| >= 2)
sig_DEGs <- res[which(res$padj < 0.05 & abs(res$log2FoldChange) >= 2), ]
sig_DEGs <- cbind(GeneName = rownames(sig_DEGs), as.data.frame(sig_DEGs))
write.xlsx(sig_DEGs, "crefo_hem_vs_man_significant_DEGs.xlsx")

# Volcano plot
res_df <- as.data.frame(res)
res_df$gene <- rownames(res_df)
res_df$regulation <- ifelse(
  is.na(res_df$padj), "Not significant",
  ifelse(res_df$padj < 0.05 & res_df$log2FoldChange >= 2, "Upregulated",
         ifelse(res_df$padj < 0.05 & res_df$log2FoldChange <= -2, "Downregulated",
                "Not significant"))
)

volcano <- ggplot(res_df, aes(x = log2FoldChange, y = -log10(padj), color = regulation)) +
  geom_point(alpha = 0.6, size = 1.5) +
  scale_color_manual(
    values = c("Downregulated"   = "#0918e6",
               "Upregulated"     = "goldenrod1",
               "Not significant" = "gray90"),
    na.value = "gray90",
    guide    = "none"
  ) +
  labs(x = "Log2FC", y = "-Log10(padj)") +
  geom_vline(xintercept = 0,        linetype = "solid",  color = "black", linewidth = 0.3) +
  geom_vline(xintercept = c(-2, 2), linetype = "dashed", color = "black", linewidth = 0.3) +
  geom_hline(yintercept = -log10(0.05), linetype = "dashed", color = "black", linewidth = 0.3) +
  theme_classic() +
  coord_cartesian(xlim = c(-15, 15)) +
  theme(
    axis.title.x = element_text(size = 18),
    axis.title.y = element_text(size = 18),
    axis.text.x  = element_text(size = 16),
    axis.text.y  = element_text(size = 16)
  )

ggsave("crefo_volcano.png", volcano, width = 6, height = 5, dpi = 600)
