---
name: 'Compactness of paracompact regular closed subspaces'
kind: general
concerns:
  properties: [completely-regular, pseudocompact, paracompact, compact]
status: lean
lean: TopologyByExample.OpenClusters.compact_closure
---
## Statement

Let $U$ be open in a completely regular pseudocompact space.
If $\overline U$ is paracompact, it is compact.

## Proof

The subspace is completely regular and
[pseudocompact](pseudocompact-regular-closed.md).
Paracompactness gives metacompactness since locally finite
refinements are point-finite. Now use [compactness under these
three hypotheses](completely-regular-pseudocompact-metacompact-implies-compact.md). $\blacksquare$
