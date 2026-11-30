#!/usr/bin/env bash
set -euo pipefail
repo="$(cd "$(dirname "$0")/../.." && pwd -P)"
out="${1:-$(mktemp -d "${TMPDIR:-/tmp}/nccl-h200.XXXXXXXX")}"
mkdir -p "$out"
out="$(cd "$out" && pwd -P)"
case "$out/" in "$repo/runtime/"*) exit 2;; esac
cd "$repo"
make -j"${JOBS:-8}" src.build BUILDDIR="$out" CUDA_HOME="${CUDA_HOME:-/usr/local/cuda}" NVCC_GENCODE='-gencode=arch=compute_90,code=sm_90'
sha256sum "$out/lib/libnccl.so.2"
