#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

export DOCKER_DEFAULT_PLATFORM=linux/amd64

nextflow run nf-core/airrflow -r 5.1.2 \
    -profile docker,emulate_amd64 \
    --mode assembled \
    --input config/assembled_public.tsv \
    --fetch_germlines airrc-imgt \
    --lineage_trees \
    --outdir results/sc_from_assembled \
    -c config/resource.config \
    -w work \
    -resume
