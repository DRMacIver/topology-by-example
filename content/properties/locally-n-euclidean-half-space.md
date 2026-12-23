---
name: Locally an n-dimensional Euclidean half-space
role: secondary
counted: false
cross_ids:
  pi-base: P000236
lean: TopologyByExample.LocalModels.Fixed true X
lean_invariant: TopologyByExample.LocalModels.fixed_iff
forms:
  adjective: locally an n-dimensional Euclidean half-space
  predicate: is locally an n-dimensional Euclidean half-space
  negation: is not locally an n-dimensional Euclidean half-space
  plural: are locally an n-dimensional Euclidean half-space
  plural_negation: are not locally an n-dimensional Euclidean half-space
---
## Definition

For $n\ge 1$ put $H^n=\mathbb R^{n-1}\times[0,\infty)$ with its subspace
topology, and let $H^0$ be a one-point space.

A space is **locally an $n$-dimensional Euclidean half-space** if there is a single
integer $n\ge 0$ such that every point has an open neighbourhood
homeomorphic to an open subset of $H^n$.

## Motivation

This is the local part of the definition of a [topological manifold with boundary](../theorems/topological-manifold-with-boundary-implies-locally-n-euclidean-half-space.md): every point has a neighbourhood like an open subset of a closed half-space of $\mathbb R^n$, with the same $n$ throughout. It allows boundary points, which being [locally $n$-Euclidean](../theorems/locally-n-euclidean-implies-locally-n-euclidean-half-space.md) does not. The [unit interval](../spaces/unit-interval/index.md) has the first property but not the second.
