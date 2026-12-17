suppressPackageStartupMessages(library(DropletUtils))

set.seed(1)

count_matrix <- matrix(
  sample.int(100L, 100L, replace = TRUE),
  nrow = 10L,
  ncol = 10L,
  dimnames = list(
    sprintf("GENEID%02d", seq_len(10L)),
    sprintf("BARCODE-%d", seq_len(10L))
  )
)

gene_symbols <- sprintf("SYMBOL%02d", seq_len(10L))

count_matrix <- as(count_matrix, "dgCMatrix")

version <- "3"

feature_type <- "Gene Expression"

write10xCounts(
  "test-data",
  count_matrix,
  gene.id=rownames(count_matrix),
  gene.symbol=gene_symbols,
  gene.type=feature_type,
  barcodes=colnames(count_matrix),
  version = version,
  type = "mtx"
)

write10xCounts(
  "test-data/matrix.h5",
  count_matrix,
  gene.id=rownames(count_matrix),
  gene.symbol=gene_symbols,
  gene.type=feature_type,
  barcodes=colnames(count_matrix),
  version = version,
  type = "hdf5"
)
