---
name: Topological manifold with boundary
role: secondary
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

Topological manifolds with boundary generalise [topological manifolds](topological-manifold.md) by allowing points whose neighbourhoods look like the closed half-space $\mathbb{R}^{n-1} \times [0, \infty)$, capturing spaces such as the closed unit interval, closed balls, and compact cobordisms. Every topological manifold with boundary is [metrizable](metrizable.md), [paracompact](paracompact.md), and [locally compact](locally-compact.md), and its boundary is itself a topological manifold of dimension $n - 1$. They are fundamental in geometric topology, differential topology, and Stokes's theorem, where manifolds naturally arise as regions bounded by lower-dimensional manifolds.
