# Fandow dual-node NCCL

The production branch `fandow/production-pairfix` is pinned to upstream `v2.32.6-1` (see `upstream.env`). The two patches enable explicitly mapped isolated InfiniBand rails, including graph-based subgroup connections. Enable only with a validated GPU-to-rail map, `NCCL_CROSS_NIC=0` and `NCCL_PXN_DISABLE=1`; leave ordinary Socket testing without the custom map.

Track NVIDIA separately as the `upstream` remote. Review baseline upgrades before integrating. The H200 build helper compiles sm_90 into an isolated directory. The source update helper fast-forwards only, and never builds or replaces a deployed binary. Match the deployed library hash across both nodes and run the actual asymmetric communication groups and a training smoke test before promoting any new artifact. Hardware-specific topology and production configuration are not stored here.
