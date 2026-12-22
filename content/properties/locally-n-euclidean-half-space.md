---
name: Locally an n-dimensional Euclidean half-space
role: secondary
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

Being locally an $n$-dimensional Euclidean half-space is the fixed-dimension local chart condition for an $n$-manifold with boundary, requiring every point—whether interior or on the boundary—to be modelled on the same half-space $H^n$. It strengthens [locally a Euclidean half-space](locally-euclidean-half-space.md) by forbidding components of different dimensions, and generalises [locally $n$-Euclidean](locally-n-euclidean.md) spaces by allowing boundary points. Invariance of domain ensures that the dimension $n$ and the distinction between interior and boundary points are topological invariants.
