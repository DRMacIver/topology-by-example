---
name: 'Local homotopy of parallel paths and torsion in weak Hausdorff spaces'
kind: implication
hypotheses: [local-path-homotopy, finite-dimensional, aspherical, weak-hausdorff]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths h1 .weakHausdorff
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Suppose $X$ is [weak Hausdorff](../properties/weak-hausdorff.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Every standard simplex is compact Hausdorff. Its continuous image in
$X$ is compact and is closed by the weak Hausdorff property.
Apply the [torsion criterion for local homotopy of paths](aspherical-refined-path-torsion.md). $\blacksquare$
