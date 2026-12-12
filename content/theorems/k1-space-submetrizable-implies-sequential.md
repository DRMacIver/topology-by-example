---
name: 'Submetrizable $k_1$-spaces are sequential'
kind: implication
hypotheses: [k1-space, submetrizable]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactTests.one_submetric_seq
---
## Statement

Submetrizable $k_1$-spaces are sequential.

## Proof

On each compact subspace the coarser metrizable topology agrees
with the original topology, since a continuous bijection from a compact
space to a Hausdorff space is a homeomorphism. A sequentially closed
set has sequentially closed trace on each of these metrizable subspaces.
These traces are closed, so the $k_1$ property gives closedness. $\blacksquare$
