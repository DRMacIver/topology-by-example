---
name: Locally n-Euclidean
role: secondary
counted: false
cross_ids:
  pi-base: P000123
lean: TopologyByExample.LocalModels.Fixed false X
lean_invariant: TopologyByExample.LocalModels.fixed_iff
forms:
  adjective: locally n-Euclidean
  predicate: is locally n-Euclidean
  negation: is not locally n-Euclidean
  plural: are locally n-Euclidean
  plural_negation: are not locally n-Euclidean
---
## Definition

A space is **locally $n$-Euclidean** if there is a single
integer $n\ge 0$ such that every point has an open neighbourhood
homeomorphic to an open subset of $\mathbb R^n$.

## Motivation

This is the condition that every point has a neighbourhood like $\mathbb R^n$, with the same $n$ throughout. It is the local part of the definition of a [topological manifold](../theorems/topological-manifold-implies-locally-n-euclidean.md). It is stronger than being [locally Euclidean](../theorems/locally-n-euclidean-implies-locally-euclidean.md), where the dimension may vary: the [disjoint sum of the real line and a point](../spaces/real-line-plus-point/index.md) satisfies only the weaker condition. For [connected](../theorems/locally-euclidean-connected-implies-locally-n-euclidean.md) spaces the two are equivalent.
