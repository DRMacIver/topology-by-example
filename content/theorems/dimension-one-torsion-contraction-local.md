---
name: Semilocal contractibility, compact neighbourhood closures and torsion in dimension at most one
kind: implication
hypotheses: [semilocally-contractible, dim-at-most-one, locally-relatively-compact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_dimOne_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1)
  .localCompact
---
## Statement

Let $X$ have [covering dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is [semilocally contractible](../properties/semilocally-contractible.md).
If $X$ is [locally relatively compact](../properties/locally-relatively-compact.md),
then its [fundamental group is torsion-free](../properties/torsion-free-fundamental-group.md)
at every basepoint.

## Proof

Cover the compact image of a singular simplex by finitely many open
sets with compact closures. Their closures have compact union,
in which the closure of the image is closed and hence compact.

A neighbourhood whose inclusion is nullhomotopic sends every
loop to a nullhomotopic loop in $X$. Hence paths in its interior
with the same endpoints are homotopic in $X$ relative to them.
Apply the [path criterion](dimension-one-refined-path-torsion.md). $\blacksquare$
