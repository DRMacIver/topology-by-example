---
name: Locally n-Euclidean
role: secondary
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

Being locally $n$-Euclidean is the fixed-dimension local chart condition for a topological $n$-manifold without boundary, ensuring that the space has a uniform local dimension everywhere. It strengthens [locally Euclidean](locally-euclidean.md) by ruling out disjoint unions of manifolds of different dimensions, and generalises [locally $1$-Euclidean](locally-one-euclidean.md) spaces to arbitrary dimension. By invariance of domain, a nonempty locally $n$-Euclidean space has a uniquely determined dimension $n$.
