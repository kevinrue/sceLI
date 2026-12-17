## BiocJobs job script: sce-filter-cell-qc
## The declared interface lives in ../sce-filter.yaml; jobParams() parses the
## command line against it, so every value below is typed, validated and
## defaulted by the time it returns.

## Test command (R, from the repository root after installing this checkout)
## BiocJobs::runJob(BiocJobs::readJob("inst/biocjobs/sce-filter-cell-qc.yaml"), params = list(infile = "test-data/sce.rna-qc.h5ad", min_umi = 500, min_features = 5, outfile = "test-data/sce.filtered.h5ad"))

## Regenerate wrappers with BiocJobs::biocjobsCLI() after changing the job spec.
params <- BiocJobs::jobParams("sceLI", "sce-filter-cell-qc")

## -- your analysis ---------------------------------------------------------
## Read inputs from params$<input name>, honour params$<option name>, and
## write every declared output to params$<output name>. Fail loudly with
## stop() on bad input; never prompt or open devices interactively.

suppressPackageStartupMessages(library(anndataR))
suppressPackageStartupMessages(library(SingleCellExperiment))

sce <- anndataR::read_h5ad(params$infile, as = "SingleCellExperiment")

## TODO: offer options to specify non-default column names for sum, detected, and subset.proportion.MT. For now, we assume the user has run sce-rna-qc.R first.
coldata <- SummarizedExperiment::colData(sce)
if (!is.null(params$min_umi)) {
    if (!"sum" %in% names(coldata)) stop("Cell metadata column 'sum' is required by min_umi", call. = FALSE)
    sce <- sce[, !is.na(coldata$sum) & coldata$sum >= params$min_umi]
    coldata <- SummarizedExperiment::colData(sce)
}
if (!is.null(params$max_umi)) {
    if (!"sum" %in% names(coldata)) stop("Cell metadata column 'sum' is required by max_umi", call. = FALSE)
    sce <- sce[, !is.na(coldata$sum) & coldata$sum <= params$max_umi]
    coldata <- SummarizedExperiment::colData(sce)
}
if (!is.null(params$min_features)) {
    if (!"detected" %in% names(coldata)) stop("Cell metadata column 'detected' is required by min_features", call. = FALSE)
    sce <- sce[, !is.na(coldata$detected) & coldata$detected >= params$min_features]
    coldata <- SummarizedExperiment::colData(sce)
}
if (!is.null(params$max_features)) {
    if (!"detected" %in% names(coldata)) stop("Cell metadata column 'detected' is required by max_features", call. = FALSE)
    sce <- sce[, !is.na(coldata$detected) & coldata$detected <= params$max_features]
    coldata <- SummarizedExperiment::colData(sce)
}
if (!is.null(params$min_mt)) {
    if (!"subset.proportion.MT" %in% names(coldata)) stop("Cell metadata column 'subset.proportion.MT' is required by min_mt", call. = FALSE)
    sce <- sce[, !is.na(coldata$subset.proportion.MT) & coldata$subset.proportion.MT >= params$min_mt]
    coldata <- SummarizedExperiment::colData(sce)
}
if (!is.null(params$max_mt)) {
    if (!"subset.proportion.MT" %in% names(coldata)) stop("Cell metadata column 'subset.proportion.MT' is required by max_mt", call. = FALSE)
    sce <- sce[, !is.na(coldata$subset.proportion.MT) & coldata$subset.proportion.MT <= params$max_mt]
}

anndataR::write_h5ad(sce, params$outfile, compression = "gzip", mode = "w")

## Provenance to the job log.
message(paste(utils::capture.output(utils::sessionInfo()), collapse = "\n"))
