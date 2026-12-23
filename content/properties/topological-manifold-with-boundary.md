---
name: Topological manifold with boundary
role: secondary
counted: false
cross_ids:
  pi-base: P000237
lean: TopologyByExample.LocalModels.Manifold true X
lean_invariant: TopologyByExample.LocalModels.manifold_iff
forms:
  adjective: topological manifold with boundary
  predicate: is a topological manifold with boundary
  negation: is not a topological manifold with boundary
  plural: are topological manifolds with boundary
  plural_negation: are not topological manifolds with boundary
---
## Definition

A **topological manifold with boundary** is a Hausdorff second-countable
space that is [locally an $n$-dimensional Euclidean half-space](locally-n-euclidean-half-space.md)
for some fixed $n\ge 0$.

## Motivation

Many natural regions, such as the [unit interval](../spaces/unit-interval/index.md) and the [closed half-plane](../spaces/closed-half-plane/index.md), look like Euclidean space except along an edge. Manifolds with boundary allow neighbourhoods modelled on a closed half-space in order to include them. They generalise [topological manifolds](../theorems/topological-manifold-implies-topological-manifold-with-boundary.md) and keep their main global properties, being [second countable](../theorems/topological-manifold-with-boundary-implies-second-countable.md) and [embeddable in a Euclidean space](../theorems/topological-manifold-with-boundary-implies-embeddable-in-euclidean-space.md).
