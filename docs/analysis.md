# Analysis and interpretation

## Study design

Two human subjects were sampled at Day 0 and Day 12.

| Sample | Input records | Input cell IDs | Retained heavy chains |
|---|---:|---:|---:|
| S1_d0 | 197 | 95 | 95 |
| S1_d12 | 237 | 111 | 110 |
| S2_d0 | 252 | 120 | 120 |
| S2_d12 | 174 | 84 | 84 |

The dataset is a subsampled training resource and
does not support population-level inference.

The source sample sheet labels tissue as PMBC,
whereas the filenames contain FNA. Tissue provenance
requires clarification.

## 1. Sequence quality control

Question: How many receptor records remain after
sequence filtering and single-cell quality control?

| Stage | Records |
|---|---:|
| Input | 860 |
| Alignment quality filtering | 848 |
| Single-cell quality control | 847 |

The final repertoire contained:

- 409 heavy-chain records
- 242 kappa light-chain records
- 196 lambda light-chain records

One light-chain-only cell was removed from S1_d12.
No multiple-heavy-chain removals were reported.

No suspicious overlaps were detected under the
pipeline's barcode and aligned-sequence criterion.

Interpretation: Most receptor records were retained.
This does not establish the absence of every possible
sequencing artifact or contamination event.

## 2. Clonal distance estimation

Question: What sequence distance should be used
for clonal assignment?

SHazaM nearest-neighbor distances were modeled
using a Gamma-Normal mixture.

| Subject | Local threshold | Workshop threshold |
|---|---:|---:|
| S1 | 0.2347065 | 0.23 |
| S2 | 0.3501909 | 0.28 |
| Mean | 0.2924487 | 0.255 |

The largest discrepancy occurred in Subject 2.

Potential explanations include workflow versions,
germline references, sequence filtering and
model-fitting settings.

The workshop used the development branch,
whereas the local run used release 5.1.2.

The exact cause was not determined. The local
threshold was retained without manual adjustment.

## 3. Clonal inference

Question: Which sampled B cells are potentially
clonally related?

| Sample | Heavy chains | Inferred clones | Maximum clone size |
|---|---:|---:|---:|
| S1_d0 | 95 | 87 | 2 |
| S1_d12 | 110 | 90 | 5 |
| S2_d0 | 120 | 102 | 3 |
| S2_d12 | 84 | 68 | 5 |

There were 339 distinct subject-specific inferred clones.

Maximum observed clone sizes were larger at Day 12
in both subjects. However, this does not establish
vaccine-induced clonal expansion.

## 4. Clonal overlap

Question: Which inferred clones were observed
at both time points?

| Subject | Shared clones | Distinct clones | Jaccard overlap |
|---|---:|---:|---:|
| S1 | 3 | 174 | 1.72% |
| S2 | 5 | 165 | 3.03% |

Shared clone identifiers:

- S1: 29, 78, 97
- S2: 8, 48, 129, 132, 146

None of the eight shared clones increased in absolute
sampled cell count between time points.

Absence from one sample does not establish biological
absence from the individual.

## 5. Repertoire diversity

Question: Does estimated repertoire diversity change
between Day 0 and Day 12?

Hill diversity numbers were estimated with 200 bootstrap
replicates at a standardized depth of 84 heavy chains.

| Sample | q = 0 | q = 1 | q = 2 |
|---|---:|---:|---:|
| S1_d0 | 73.91 | 70.34 | 65.44 |
| S1_d12 | 67.63 | 61.82 | 54.31 |
| S2_d0 | 70.50 | 66.03 | 60.28 |
| S2_d12 | 65.85 | 58.31 | 48.34 |

Estimated diversity decreased at Day 12 across
all three diversity orders in both subjects.

Uncertainty intervals overlapped. Bootstrap sampling
does not substitute for biological replication.

## 6. Antibody lineage reconstruction

Question: What evolutionary relationships are
inferred within individual B cell clones?

Dowser generated three lineage trees for Subject 2.

| Clone | Observed tip isotypes |
|---|---|
| 67 | IgG1 and IgA1 |
| 127 | IgG1 |
| 132 | IgM |

Clone 67 contains multiple antibody isotypes.
This is consistent with class-switch recombination
within an inferred lineage, but the exact direction
and timing cannot be established.

Clone 132 was observed at both collection time points.

Subject 1 had no eligible clones after sequence
formatting with minseq = 3.

The precise sequence-level causes of ineligibility
were not independently established.

[Lineage trees](../figures/lineage_trees/S2_lineage_trees_corrected.pdf)

## 7. Somatic hypermutation

Question: Do mutation-frequency distributions differ
across antibody groups and collection time points?

Observations:

- IgG and IgA generally had higher median mutation
  frequencies than IgM.
- Heavy-chain medians exceeded light-chain medians
  across all four samples.
- Temporal changes were inconsistent between subjects.
- Some light-chain records showed unusually high
  estimated mutation frequencies.

Mutation frequency measures sequence differences
relative to an inferred germline reference.

It does not directly measure antibody affinity,
antigen specificity or neutralization.

High mutation estimates may reflect genuine
diversification or technical uncertainty.

The exported plots retain the original sample-specific
y-axis scales.

Figures:

- [Mutation frequency by constant-region gene](../figures/mutation_frequency/mutation_frequency_sample.pdf)
- [Mutation frequency by locus](../figures/mutation_frequency/mutation_frequency_sample_locus.pdf)

## Scope and limitations

This is an independent tutorial reproduction.

The numerical threshold discrepancy remains unresolved.
The analysis was not designed to establish vaccine
efficacy, antigen specificity or causal immune mechanisms.

No additional biological validation was performed.
