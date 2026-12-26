---
name: Topological manifold
role: secondary
counted: false
cross_ids:
  pi-base: P000124
lean: TopologyByExample.LocalModels.Manifold false X
lean_invariant: TopologyByExample.LocalModels.manifold_iff
forms:
  adjective: topological manifold
  predicate: is a topological manifold
  negation: is not a topological manifold
  plural: are topological manifolds
  plural_negation: are not topological manifolds
---
## Definition

A **topological manifold** is a Hausdorff second-countable
space that is [locally $n$-Euclidean](locally-n-euclidean.md)
for some fixed $n\ge 0$.

## Motivation

Manifolds look like $\mathbb R^n$ near every point, and the [Hausdorff](../theorems/topological-manifold-implies-t2.md) and [second countable](../theorems/topological-manifold-implies-second-countable.md) conditions exclude examples such as the [line with two origins](../spaces/line-two-origins/index.md) and the [long line](../spaces/long-line/index.md). With these conditions every manifold is [embeddable in a Euclidean space](../theorems/topological-manifold-implies-embeddable-in-euclidean-space.md), and in particular metrizable. The [real line](../spaces/real-line/index.md), the [circle](../spaces/circle/index.md), the [sphere](../spaces/sphere/index.md) and the [real projective plane](../spaces/real-projective-plane/index.md) are examples.
