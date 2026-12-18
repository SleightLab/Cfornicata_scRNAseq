# Serpin phylogenetic tree

Alignment and tree files for the serpin phylogeny (Fig. 3b) in: Gastropod cell atlas reveals serpin-expressing haemocytes as an ancient signature of protostome innate immunity

## Contents

| File | What it is |
|---|---|
| `serpin_alignment_trimmed.fa` | Trimmed amino acid alignment (130 sequences, 253 columns) |
| `serpin_tree_full.treefile` | Maximum likelihood tree with all 130 sequences (Newick) |
| `serpin_tree_figure3b.treefile` | Tree shown in the figure including branch lengths, with 120 sequences (Newick) |

## How the tree was made

Sequences were aligned with MAFFT and trimmed with trimAl as indicated in the methods section of the paper. The tree was built in IQ-TREE with the Q.PFAM+I+G4 model (chosen by ModelFinder), 1000 SH-aLRT replicates and 1000 ultrafast bootstraps (seed 920886). Support values are shown as SH-aLRT/bootstrap.

For the figure, the tree was rooted with the *Drosophila melanogaster* sequence FBtr0307307, and 10 sequences unsuitable for the analysis were pruned: XM_013236024.1, XM_013236101.1, XM_078928633.1, NODE_26145, NODE_524774, XM_034448856.1, XM_034448862.1, XM_034472262.1, Teg00004889-RA and GKTQ010951416.1.

## Sequence names

Names are written as `Species - sequence ID`, for example `Crepidula_fornicata - NODE_31949_g15596_i0.p1`. They were edited after the analysis to include the species.

## Visualising the tree

The `.treefile` files are in Newick format and can be opened in any tree viewer:

- **TreeViewer** (https://treeviewer.org) – native viewer used to draw the tree in the paper. Click Open and select the treefile.
- **iTOL** (https://itol.embl.de) – web-based, no installation needed. Click Upload and select the treefile.

`serpin_tree_figure3b.treefile` is the pruned tree shown in the paper. `serpin_tree_full.treefile` contains all sequences and is unrooted; to match the paper, root it on `Drosophila_melanogaster - FBtr0307307`.

Node labels show branch support as SH-aLRT/UFBoot (e.g. `95.3/98`).
