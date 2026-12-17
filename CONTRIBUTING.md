
Launch an interactive R session in a container with the `sceLI` package installed.
The current working directory will be mounted to `/work` in the container.

```bash
docker run --rm -it \
  -v "$PWD:/work" \
  -w /work \
  ghcr.io/kevinrue/sceli:main \
  R --no-init-file
```

Interactively run the code of the relevant wrapper scripts to produce the test outputs, e.g. for `normalize-rna-counts-se.R`:

```r
params <- list(infile = "test-data/sce.rna-qc.h5ad", outfile = "test-data/sce.normalized.h5ad"))
sce <- anndataR::read_h5ad("test-data/sce.h5ad", as = "SingleCellExperiment")
sce <- scrapper::normalizeRnaCounts.se(sce)
assay(sce, "logcounts") <- as(assay(sce, "logcounts"), "dgCMatrix")
anndataR::write_h5ad(
  object = sce,
  path = params$outfile,
  compression = "gzip",
  mode = "w"
)
```
