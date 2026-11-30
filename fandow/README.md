# Fandow dual-node NCCL

The production branch `fandow/production-pairfix` is pinned to upstream `v2.32.6-1` (see `upstream.env`). The two patches enable explicitly mapped isolated InfiniBand rails, including graph-based subgroup connections. Enable only with a validated GPU-to-rail map, `NCCL_CROSS_NIC=0` and `NCCL_PXN_DISABLE=1`; leave ordinary Socket testing without the custom map.

Track NVIDIA separately as the `upstream` remote. Review baseline upgrades before integrating. The H200 build helper compiles sm_90 into an isolated directory. The source update helper fast-forwards only, and never builds or replaces a deployed binary. Match the deployed library hash across both nodes and run the actual asymmetric communication groups and a training smoke test before promoting any new artifact. Hardware-specific topology and production configuration are not stored here.

## Sync the deployed runtime

- Source: run `bash fandow/scripts/sync-source.sh` on the production branch. It fetches our fork and only fast-forwards; it does not build or change the loaded library.
- Binary: use the pinned [H200 pairfix deployed snapshot](https://github.com/FandowAI/nccl-native-nodes/releases/tag/h200-pairfix-deployed-20261130), rather than rebuilding separately on each node. It is the existing Linux x86-64 H200 / CUDA 13.0 runtime, not a CI rebuild. The tag is the associated source snapshot, not an independently verified build receipt.

Download `libnccl.so.2` and `SHA256SUMS` into a staging directory on each node:

```bash
gh release download h200-pairfix-deployed-20261130 \
  -R FandowAI/nccl-native-nodes -p libnccl.so.2 -p SHA256SUMS
sha256sum -c SHA256SUMS
```

The expected SHA256 is `6be3ed6b7d8619fc90bbaebf2ed44d6de9a321089b4861e045f29c45f99b95d4`. Keep the previous runtime for rollback. Only promote a different runtime between jobs; confirm on both nodes that the launcher selects the verified library and that workers actually load it. For this deployment the runtime prefix is `/data/moe/nccl-native-nodes/runtime` and the library is under `lib/`. Do not put the staged binary in Git.
