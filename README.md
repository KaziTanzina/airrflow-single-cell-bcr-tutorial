# Single-cell B cell receptor repertoire analysis

Kazi Tanzina Begum

Independent reproduction of the nf-core/airrflow
single-cell B cell receptor (BCR) analysis tutorial,
completed on December 8, 2026.

This repository documents the computational workflow,
selected results, and downstream visualization scripts
for adaptive immune receptor repertoire analysis using
nf-core/airrflow and the Immcantation framework.

## Overview

The analysis examines BCR clonal composition, repertoire
diversity, somatic hypermutation, and antibody lineage
relationships across two longitudinal sampling time points.

The workflow was executed locally using assembled AIRR
sequence data.

## Workflow

    Assembled AIRR sequences
              |
              v
    V(D)J annotation and sequence filtering
              |
              v
    Single-cell quality control
              |
              v
    Clonal distance estimation and assignment
              |
              v
    Germline reconstruction
              |
              +--> Clonal abundance and overlap
              +--> Repertoire diversity
              +--> Somatic hypermutation
              +--> Antibody lineage reconstruction

## Repository structure

    config/     Sample metadata and resource configuration
    scripts/    Pipeline execution and visualization scripts
    figures/    Selected analysis figures
    docs/       Analysis details and computational provenance

## Data availability

The analysis uses publicly available
[nf-core/airrflow tutorial data](https://doi.org/10.5281/zenodo.11373741).

The dataset contains 860 assembled receptor records
from four samples representing two human subjects
at Day 0 and Day 12.

Input URLs and sample metadata are provided in
[`config/assembled_public.tsv`](config/assembled_public.tsv).

Original sequence files and intermediate computational
outputs are not distributed in this repository.

## Requirements

- Nextflow 26.10.7
- Java 21
- Docker 29.6.2
- nf-core/airrflow 5.1.2

The original analysis was performed on an Apple Silicon
MacBook Air with 10 CPU cores and 16 GiB RAM using
AMD64 containers.

Additional software versions and analysis parameters
are recorded in [Computational provenance](docs/provenance.md).

## Usage

Clone the repository:

    git clone https://github.com/KaziTanzina/airrflow-single-cell-bcr-tutorial.git
    cd airrflow-single-cell-bcr-tutorial

Create a separate execution directory to avoid
overwriting the distributed figures:

    run_dir=$(mktemp -d)
    cp -R scripts config "$run_dir/"
    cd "$run_dir"

Run the workflow with Docker active:

    bash scripts/run_airrflow.sh

Pipeline outputs are written to:

    results/sc_from_assembled/

The completed local run used downloaded tutorial files.
The public-URL runner has passed syntax validation
but has not undergone a complete independent rerun.

### Visualization scripts

| Script | Purpose |
|---|---|
| [run_airrflow.sh](scripts/run_airrflow.sh) | Execute the version-pinned AIRRflow workflow |
| [16_correct_lineage_trees.R](scripts/16_correct_lineage_trees.R) | Visualize existing Dowser lineage trees |
| [19_export_mutation_figures.R](scripts/19_export_mutation_figures.R) | Export existing mutation-frequency plots |

Figure-generation instructions and output paths are
provided in [Computational provenance](docs/provenance.md).

## Selected results

| Metric | Value |
|---|---:|
| Input receptor records | 860 |
| Retained receptor records | 847 |
| Sequence retention | 98.49% |
| Retained cell IDs | 409 |
| Subject-specific inferred clones | 339 |
| Clones observed at both time points | 8 |
| Reconstructed antibody lineage trees | 3 |

Estimated repertoire diversity was lower at Day 12
in both subjects, although uncertainty intervals overlapped.
Mutation-frequency changes were not consistent across
subjects.

### Figures

| Analysis | Output |
|---|---|
| Antibody lineage reconstruction | [PDF](figures/lineage_trees/S2_lineage_trees_corrected.pdf) |
| Mutation frequency by constant-region gene | [PDF](figures/mutation_frequency/mutation_frequency_sample.pdf) |
| Mutation frequency by receptor locus | [PDF](figures/mutation_frequency/mutation_frequency_sample_locus.pdf) |

See [Analysis and interpretation](docs/analysis.md)
for detailed results and limitations.

## Reproducibility notes

- The local clonal distance threshold differs from
  the value reported during the workshop.
- The reason for this discrepancy remains unresolved.
- The analysis supports descriptive comparisons
  rather than population-level vaccine conclusions.
- No new clonal inference or lineage reconstruction
  method was developed in this project.

## References

1. Gabernet et al. (2024).
   nf-core/airrflow: An adaptive immune receptor
   repertoire analysis workflow employing the
   Immcantation framework.
   PLOS Computational Biology.
   https://doi.org/10.1371/journal.pcbi.1012265

2. Hoehn, Pybus and Kleinstein (2022).
   Phylogenetic analysis of migration, differentiation,
   and class switching in B cells.
   PLOS Computational Biology.
   https://doi.org/10.1371/journal.pcbi.1009885

Resources:

- [nf-core/airrflow](https://github.com/nf-core/airrflow)
- [AIRRflow documentation](https://nf-co.re/airrflow/5.1.2)
- [Immcantation](https://immcantation.org)

## Data attribution

Meng, Hailong; Jensen, Cole; Gabernet, Gisela.
nf-core/airrflow tutorial data.

https://doi.org/10.5281/zenodo.11373741

The source dataset is licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Figures were generated independently using AIRRflow
outputs. The lineage-tree layout was modified for
readability without changing the inferred trees.

The dataset license is separate from any license
applicable to repository code.

## Acknowledgments

Thanks to the nf-core/airrflow workshop instructors,
the Immcantation developers, and the tutorial data
contributors for the training resources.
