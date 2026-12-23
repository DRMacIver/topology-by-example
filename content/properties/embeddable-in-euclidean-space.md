---
name: Embeddable in Euclidean space
role: secondary
counted: false
cross_ids:
  pi-base: P000184
lean: TopologyByExample.EuclideanEmbeddable X
lean_invariant: TopologyByExample.Homeomorph.euclideanEmbeddable_iff
forms:
  adjective: embeddable in Euclidean space
  predicate: is embeddable in Euclidean space
  negation: is not embeddable in Euclidean space
  plural: are embeddable in Euclidean space
  plural_negation: are not embeddable in Euclidean space
---
## Definition

A space is **embeddable in Euclidean space** if it is homeomorphic to a subspace
of $\mathbb{R}^n$ for some finite $n$.

## Motivation

This property describes the spaces that can be realised as subsets of some $\mathbb R^n$. There is an intrinsic characterisation: they are [exactly the second countable metrizable spaces of finite covering dimension](../theorems/euclidean-embeddability-characterisation.md). Every [topological manifold](../theorems/topological-manifold-implies-embeddable-in-euclidean-space.md) is among them. The [Hilbert cube](../spaces/hilbert-cube/index.md) is second countable and metrizable, but is not embeddable in any Euclidean space.
