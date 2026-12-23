---
name: Locally a Euclidean half-line
role: secondary
cross_ids:
  pi-base: P000241
lean: "TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))"
lean_invariant: TopologyByExample.LocalModels.charts_iff
forms:
  adjective: locally a Euclidean half-line
  predicate: is locally a Euclidean half-line
  negation: is not locally a Euclidean half-line
  plural: are locally a Euclidean half-line
  plural_negation: are not locally a Euclidean half-line
---
## Definition

A space is **locally a Euclidean half-line** if each point has an open
neighbourhood homeomorphic to an open subset of $[0,\infty)$.
The image can be shrunk to a half-open interval at zero or to an open
interval at any other point.

## Motivation

Being locally a Euclidean half-line is the one-dimensional case of being [locally a Euclidean half-space](locally-euclidean-half-space.md), capturing the local structure of one-dimensional manifolds with boundary such as closed intervals and half-lines. It generalises [locally $1$-Euclidean](locally-one-euclidean.md) spaces by allowing endpoints modelled on $[0,\infty)$. Under [Hausdorff](t2.md) and [second-countable](second-countable.md) hypotheses, every connected space with this property is homeomorphic to the circle, the real line, a half-open interval, or a closed interval.
