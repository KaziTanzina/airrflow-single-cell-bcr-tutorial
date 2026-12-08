# Single-Cell BCR Repertoire Analysis Using AIRRflow

Author: Kazi Tanzina Begum
Training date: December 8, 2026
Training: nf-core/airrflow workshop

## 1. Objective

Independently reproduce the AIRRflow single-cell B-cell
receptor analysis tutorial and understand the biological
and computational interpretation of its outputs.

This is a training and reproducibility exercise using
an existing pipeline, not a novel research methodology.

## 2. Data

Source: https://zenodo.org/records/11373741

- Human subjects: 2
- Samples: 4
- Time points: Day 0 and Day 12
- Input receptor records: 860
- Sample-specific cell IDs: 410

| Sample | Sequences | Cell IDs |
|---|---:|---:|
| S1_d0 | 197 | 95 |
| S1_d12 | 237 | 111 |
| S2_d0 | 252 | 120 |
| S2_d12 | 174 | 84 |

## 3. Computational environment

- MacBook Air, Apple Silicon
- CPU cores: 10
- System RAM: 16 GiB
- Java: OpenJDK 21.0.13.1
- Nextflow: 26.10.7
- AIRRflow: 5.1.2
- Pipeline revision: 601bbe64a4
- Docker: 29.6.2
- Container architecture: linux/amd64
- R: 4.5.3
- EnchantR: 0.1.25
- SHazaM: 1.3.2
- SCOPer: 1.5.0
- Alakazam: 1.4.3
- Dowser: 2.4.1

## 4. Pipeline execution

    conda activate airrflow_env
    export PATH="$PWD/bin:$PATH"
    export DOCKER_DEFAULT_PLATFORM=linux/amd64

    nextflow run nf-core/airrflow -r 5.1.2 \
      -profile docker,emulate_amd64 \
      --mode assembled \
      --input config/assembled_local.tsv \
      --fetch_germlines airrc-imgt \
      --lineage_trees \
      --outdir results/sc_from_assembled \
      -c config/resource.config \
      -w work \
      -resume

Execution summary:

- Runtime: 20 minutes 34 seconds
- Successful tasks: 45
- CPU hours: 0.8
- Pipeline status: Successful

## 5. Sequence annotation and filtering

Question:
How many receptor sequences remain after annotation
and quality filtering?

Observation:

| Processing stage | Sequences |
|---|---:|
| Original input | 860 |
| IgBLAST annotation | 860 |
| Change-O annotation | 860 |
| Alignment quality filtering | 848 |
| Productive sequence filtering | 848 |
| Junction length filtering | 848 |
| Single-cell QC | 847 |

Overall retention: 98.49%.

Interpretation:
Most receptor records were retained. Twelve records
were removed during alignment quality filtering and
one during single-cell QC.

Limitation:
The exact record-level reasons for the twelve initial
exclusions were not independently investigated.

## 6. Single-cell quality control

Question:
Are the retained cells suitable for heavy-chain-based
clonal inference?

Results:

- Retained heavy-chain records: 409
- Retained kappa light-chain records: 242
- Retained lambda light-chain records: 196
- Retained sample-specific cell IDs: 409
- Light-chain-only cells removed: 1
- Multiple-heavy-chain removals: 0
- Suspicious cross-sample overlaps detected: 0

Interpretation:
One lambda light-chain record from S1_d12 was
removed because its cell lacked a retained heavy chain.

Limitation:
The contamination check does not exclude every
possible form of contamination.

## 7. Clonal distance threshold

Question:
What sequence distance should be used to identify
potentially clonally related B cells?

Method:
SHazaM nearest-neighbor distance estimation and
Gamma-Normal mixture-model fitting.

Parameters:

- Method: gmm
- Model: gamma-norm
- Target specificity: 0.995
- Edge parameter: 0.9
- Requested subsampling limit: 10000

| Subject | Workshop | Local analysis |
|---|---:|---:|
| S1 | 0.23 | 0.2347065 |
| S2 | 0.28 | 0.3501909 |
| Mean | 0.255 | 0.2924487 |

Interpretation:
The largest discrepancy occurred in Subject 2.

Limitation:
The workshop used the development branch, whereas
the local analysis used stable release 5.1.2.
Reference versions, filtering and model-fitting settings
may contribute to the difference.

The exact cause remains unresolved. No threshold
was manually changed to reproduce the workshop result.

## 8. Clonal assignment

Question:
Which B cells potentially descend from a common
ancestral B cell?

Method:
SCOPer hierarchical clustering using compatible V/J
assignments, junction length and nucleotide similarity.

- Clustering: hierarchical
- Linkage: single
- Grouping: subject_id
- Estimated mean threshold: 0.2924487

| Sample | Heavy chains | Clones | Largest clone |
|---|---:|---:|---:|
| S1_d0 | 95 | 87 | 2 |
| S1_d12 | 110 | 90 | 5 |
| S2_d0 | 120 | 102 | 3 |
| S2_d12 | 84 | 68 | 5 |

Distinct subject-specific inferred clones: 339.

Interpretation:
Both subjects had larger maximum observed clone
sizes at Day 12.

Limitation:
Inferred clonal relationships depend on clustering
assumptions and the selected distance threshold.

## 9. Clonal overlap

Question:
Which clones were observed at both time points?

| Subject | Shared clones | Distinct clones | Jaccard overlap |
|---|---:|---:|---:|
| S1 | 3 | 174 | 1.72% |
| S2 | 5 | 165 | 3.03% |

Shared clone IDs:

- S1: 29, 78, 97
- S2: 8, 48, 129, 132, 146

None of the eight shared clones increased in absolute
sampled cell count between Day 0 and Day 12.

Six remained unchanged and two decreased.

Interpretation:
The largest observed clones were bigger at Day 12,
but this does not establish expansion of the eight
shared clones.

Limitation:
Absence from a sample does not establish biological
absence from the individual's immune repertoire.

## 10. Repertoire diversity

Question:
Does repertoire diversity differ between Day 0
and Day 12?

Method:
Hill diversity numbers using Alakazam.

- Standardized sample size: 84 heavy chains
- Bootstrap repetitions: 200

| Sample | Richness | Shannon diversity | Inverse Simpson |
|---|---:|---:|---:|
| S1_d0 | 73.91 | 70.34 | 65.44 |
| S1_d12 | 67.63 | 61.82 | 54.31 |
| S2_d0 | 70.50 | 66.03 | 60.28 |
| S2_d12 | 65.85 | 58.31 | 48.34 |

Interpretation:
Estimated diversity decreased at Day 12 in both
subjects across all three diversity orders.

Limitation:
Uncertainty intervals overlap. Two biological subjects
are insufficient for a general vaccine-effect conclusion.

## 11. Antibody lineage reconstruction

Question:
How are sequences within inferred B-cell clones
evolutionarily related?

Method:
Dowser heavy-chain lineage reconstruction.

Minimum sequence requirement: 3.

Subject 1:
No clones remained eligible after sequence formatting.

Subject 2:
Three lineage trees were generated.

| Clone | Observed tip isotypes |
|---|---|
| 67 | IgG1 and IgA1 |
| 127 | IgG1 |
| 132 | IgM |

Interpretation:
Clone 67 contains different antibody isotypes within
one inferred lineage. Clone 132 was observed at both
sampling time points.

Limitation:
The exact timing and direction of class switching
cannot be established from these trees alone.

The precise reason each Subject 1 clone failed
formatting eligibility was not independently verified.

The original tree figure contained clipped legends.
It was regenerated from the saved Dowser RDS objects
without reconstructing or modifying the underlying trees.

Figure:

[Antibody lineage trees](figures/lineage_trees/S2_lineage_trees_corrected.pdf)

## 12. Somatic hypermutation

Question:
Do mutation frequencies differ across antibody
classes, receptor loci and collection time points?

Method:
SHazaM observedMutations, comparing observed
sequences with reconstructed germline alignments.

Observations:

- IgG and IgA generally showed higher median
  mutation frequencies than IgM.
- Heavy-chain median mutation frequencies exceeded
  light-chain medians in all four samples.
- Temporal changes were not consistent across subjects.
- Some light-chain records had unusually high
  estimated mutation frequencies.

Interpretation:
The results illustrate differences in antibody
sequence diversification.

Limitation:
Mutation frequency alone does not establish antigen
specificity, binding affinity or neutralization activity.

High mutation estimates may also reflect germline
assignment or alignment uncertainty.

The original plots use different panel y-axis scales.

Figures:

- [Mutation frequency by constant-region gene](figures/mutation_frequency/mutation_frequency_sample.pdf)
- [Mutation frequency by locus](figures/mutation_frequency/mutation_frequency_sample_locus.pdf)

## 13. Reproducibility and outstanding issues

- Numerical threshold discrepancy with the workshop.
- Potential sensitivity to clonal distance thresholds.
- Deprecated SCOPer split_light behavior.
- Unidentified day metadata header warning.
- Exact sequence-level filtering provenance.
- Limited biological sample size.

These issues are documented without modifying the
original analytical settings.

## 14. Conclusion

The AIRRflow single-cell BCR tutorial was successfully
executed on a local Apple Silicon computer using Docker.

The workflow covered receptor annotation, quality control,
clonal inference, repertoire diversity, mutation analysis
and antibody lineage reconstruction.

The results are descriptive and demonstrate independent
implementation of an existing bioinformatics workflow.

## 15. References and acknowledgment

AIRRflow:
https://nf-co.re/airrflow/5.1.2

Source code:
https://github.com/nf-core/airrflow

AIRRflow publication:
https://doi.org/10.1371/journal.pcbi.1012265

Immcantation:
https://immcantation.org

Tutorial data:
https://zenodo.org/records/11373741

Dowser:
https://doi.org/10.1371/journal.pcbi.1009885

Acknowledgment:

The training provided by Gisela Gabernet and Huimin Lyu
introduced the workflow and its biological interpretation.

This repository documents independent tutorial reproduction
and does not represent an official Yale research collaboration.

## 16. Reproducing the analysis

For independent reproduction, use the portable sample
sheet at config/assembled_public.tsv instead of
config/assembled_local.tsv in the pipeline command.

The public sample sheet contains Zenodo URLs rather
than machine-specific absolute paths.

Raw sequence data and intermediate files are not
distributed with this repository.

## 17. Repository scope

Generated figures are shared with dataset attribution.

The public-URL execution script has passed syntax
validation but has not been independently rerun.

The completed local analysis used downloaded input files.

## 18. Dataset attribution

Dataset: nf-core/airrflow tutorial data

Creators: Meng, Hailong, Jensen, Cole, Gabernet, Gisela

Source: https://zenodo.org/records/11373741

License: Creative Commons Attribution 4.0 International
https://creativecommons.org/licenses/by/4.0/

The figures were generated independently from AIRRflow
tutorial outputs. The lineage-tree layout was modified
for readability without changing the inferred trees.

Original receptor sequence data are not redistributed.
