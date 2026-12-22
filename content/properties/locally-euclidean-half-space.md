---
name: Locally a Euclidean half-space
role: secondary
cross_ids:
  pi-base: P000235
lean: TopologyByExample.LocalModels.Variable true X
lean_invariant: TopologyByExample.LocalModels.variable_iff
forms:
  adjective: locally a Euclidean half-space
  predicate: is locally a Euclidean half-space
  negation: is not locally a Euclidean half-space
  plural: are locally a Euclidean half-space
  plural_negation: are not locally a Euclidean half-space
---
## Definition

For $n\ge 1$ put $H^n=\mathbb R^{n-1}\times[0,\infty)$ with its subspace
topology, and let $H^0$ be a one-point space.

A space is **locally a Euclidean half-space** if each point has an open
neighbourhood homeomorphic to an open subset of $H^n$ for some
integer $n\ge 0$. The dimension may depend on the point.

## Motivation

Being locally a Euclidean half-space is the local chart condition for topological manifolds with boundary, allowing the dimension to vary from component to component. It generalises [locally Euclidean](locally-euclidean.md) spaces by permitting boundary points modelled on $\mathbb{R}^{n-1} \times [0,\infty)$, and relaxes [locally $n$-Euclidean half-space](locally-n-euclidean-half-space.md) by dropping the requirement of a single global dimension. Together with [Hausdorff](t2.md) and [second-countable](second-countable.md) hypotheses, it characterises classical manifolds with boundary.
