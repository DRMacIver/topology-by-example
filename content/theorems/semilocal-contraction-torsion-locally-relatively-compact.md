---
name: Torsion in locally relatively compact semilocally contractible aspherical spaces
kind: implication
hypotheses: [semilocally-contractible, finite-dimensional, aspherical, locally-relatively-compact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1) .localCompact
---
## Statement

Let $X$ be [semilocally contractible](../properties/semilocally-contractible.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). If $X$ is
[locally relatively compact](../properties/locally-relatively-compact.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Cover the compact image of a singular simplex by finitely many
open sets with compact closure. The closure of the image is a
closed subset of the union of these compact closures and is
therefore compact.
Apply the [path refinement criterion](aspherical-refined-path-torsion.md)
using the local contractions. $\blacksquare$
