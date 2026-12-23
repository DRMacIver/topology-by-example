---
name: Locally Hausdorff
role: secondary
cross_ids:
  pi-base: P000084
lean: TopologyByExample.LocallyHausdorffSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyHausdorffSpace_iff
forms:
  adjective: locally Hausdorff
  predicate: is locally Hausdorff
  negation: is not locally Hausdorff
  plural: are locally Hausdorff
  plural_negation: are not locally Hausdorff
---
## Definition

A space is **locally Hausdorff** if every point has a [Hausdorff](t2.md) neighbourhood in the subspace topology.

## Motivation

Local Hausdorffness captures spaces that are built by gluing [Hausdorff](t2.md) open charts together without requiring the resulting global space to remain Hausdorff, as occurs in non-Hausdorff manifolds such as the line with two origins and in étale spaces of sheaves. Every locally Hausdorff space is [$T_1$](t1.md), since each point is closed in a Hausdorff neighbourhood and hence closed globally. It is strictly weaker than being Hausdorff, yet strong enough to preserve many local separation properties.
