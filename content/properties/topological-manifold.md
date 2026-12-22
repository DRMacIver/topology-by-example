---
name: Topological manifold
role: secondary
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

Topological manifolds are the spaces that look locally like $\mathbb{R}^n$ while remaining globally well behaved through the [Hausdorff](t2.md) and [second-countable](second-countable.md) axioms, which exclude pathologies such as the line with two origins and the long line. Every topological manifold is [metrizable](metrizable.md), [paracompact](paracompact.md), and [locally compact](locally-compact.md), and is a special case of a [topological manifold with boundary](topological-manifold-with-boundary.md). Examples include the [real line](../spaces/real-line/index.md), the [circle](../spaces/circle/index.md), and the [real projective plane](../spaces/real-projective-plane/index.md), and manifolds form the primary objects of geometric and algebraic topology.
