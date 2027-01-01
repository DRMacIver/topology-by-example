---
name: 'Local homotopy of parallel paths and torsion in locally relatively compact spaces'
kind: implication
hypotheses: [local-path-homotopy, finite-dimensional, aspherical, locally-relatively-compact]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths h1 .localCompact
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

A singular simplex has compact image. Cover it by finitely many open
sets with compact closures. The closure of the image is closed in the
compact union of these closures and hence compact.
Apply the [torsion criterion for local homotopy of paths](aspherical-refined-path-torsion.md). $\blacksquare$
