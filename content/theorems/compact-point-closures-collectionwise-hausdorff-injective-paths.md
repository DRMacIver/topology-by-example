---
name: 'Splicing injective paths with compact point closures in collectionwise Hausdorff T₀ spaces'
kind: implication
hypotheses: [compact-point-closures, t0, collectionwise-hausdorff, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paths_of_closedPoints
lean_proof: >-
  TopologyByExample.CollectionwiseHausdorffSpace.paths_of_closedPoints
  (TopologyByExample.CompactPointClosures.closed h1)
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md) [$T_0$](../properties/t0.md)
space with [compact point closures](../properties/compact-point-closures.md).
Then $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
Two points with disjoint closures have distinct closed specialisations.
Collectionwise Hausdorffness separates the latter by disjoint open sets,
which also contain the original two points. Hence any pair in the closure
of the diagonal has a common specialisation. The
[path splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
now gives injective paths. $\blacksquare$
