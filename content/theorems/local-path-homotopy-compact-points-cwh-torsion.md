---
name: 'Local homotopy of parallel paths and torsion in collectionwise Hausdorff T₀ spaces with compact point closures'
kind: implication
hypotheses: [local-path-homotopy, compact-point-closures, finite-dimensional, aspherical, collectionwise-hausdorff, t0]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths h1
  (TopologyByExample.CompactPointClosures.simplex_cwh h2)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md).
Assume $X$ has [compact point closures](../properties/compact-point-closures.md).
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) and [$T_0$](../properties/t0.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Every point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
Collectionwise Hausdorffness separates a closed point from a closed
discrete set missing it. Adjoin the point to the set, expand to
pairwise disjoint open neighbourhoods and unite those belonging to
the original set.
A standard simplex is compact and metrisable, hence sequential.
Thus the [closure of its image is compact](compact-closures-of-sequential-images.md).
Apply the [torsion criterion for local homotopy of paths](aspherical-refined-path-torsion.md). $\blacksquare$
