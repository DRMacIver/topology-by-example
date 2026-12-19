---
name: Local path connectedness, compact neighbourhood closures and torsion in dimension at most one
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, dim-at-most-one, locally-relatively-compact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne
  h2
  .localCompact
---
## Statement

Let $X$ have [covering dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [locally path connected](../properties/locally-path-connected.md) and
[semilocally simply connected](../properties/semilocally-simply-connected.md).
If $X$ is [locally relatively compact](../properties/locally-relatively-compact.md),
then its [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

Cover the compact image of a singular simplex by finitely many open
sets with compact closures. Their closures have compact union,
in which the closure of the image is closed and hence compact.

Apply the [based loop criterion](dimension-one-based-loop-torsion.md). $\blacksquare$
