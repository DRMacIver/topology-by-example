---
name: Simply connected neighbourhoods, compact neighbourhood closures and torsion in dimension at most one
kind: implication
hypotheses: [weakly-locally-simply-connected, dim-at-most-one, locally-relatively-compact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1)
  .localCompact
---
## Statement

Let $X$ have [covering dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md).
If $X$ is [locally relatively compact](../properties/locally-relatively-compact.md),
then its [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

Cover the compact image of a singular simplex by finitely many open
sets with compact closures. Their closures have compact union,
in which the closure of the image is closed and hence compact.

Inside a simply connected neighbourhood, any two paths with the
same endpoints are homotopic relative to them. This remains true
for paths inside the interior, with the homotopy taken in $X$.
Apply the [path criterion](dimension-one-refined-path-torsion.md). $\blacksquare$
