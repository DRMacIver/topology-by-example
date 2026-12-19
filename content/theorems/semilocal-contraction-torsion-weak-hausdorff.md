---
name: Torsion in weak Hausdorff semilocally contractible aspherical spaces
kind: implication
hypotheses: [semilocally-contractible, finite-dimensional, aspherical, weak-hausdorff]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_semiContractible h1) .weakHausdorff
---
## Statement

Let $X$ be [semilocally contractible](../properties/semilocally-contractible.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). If $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

The standard simplex is compact Hausdorff. Its image under any
continuous map to $X$ is therefore both compact and closed.
Apply the [path refinement criterion](aspherical-refined-path-torsion.md)
using the local contractions. $\blacksquare$
