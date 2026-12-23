---
name: Locally 1-Euclidean
role: secondary
cross_ids:
  pi-base: P000155
lean: TopologyByExample.LocalModels.Charts X ℝ
lean_invariant: TopologyByExample.LocalModels.charts_iff
forms:
  adjective: locally 1-Euclidean
  predicate: is locally 1-Euclidean
  negation: is not locally 1-Euclidean
  plural: are locally 1-Euclidean
  plural_negation: are not locally 1-Euclidean
---
## Definition

A space is **locally $1$-Euclidean** if every point has an open
neighbourhood homeomorphic to an open subset of $\mathbb R$.
One can shrink the image to an open interval about the chosen point,
so the neighbourhood may be taken homeomorphic to the whole line.

## Motivation

Being locally $1$-Euclidean is the one-dimensional case of being [locally $n$-Euclidean](locally-n-euclidean.md), capturing the local structure of one-dimensional manifolds without boundary. It is stronger than being [locally a Euclidean half-line](locally-half-line.md) (which also allows endpoints) and [locally orderable](locally-orderable.md). While every connected [Hausdorff](t2.md) [second-countable](second-countable.md) locally $1$-Euclidean space is homeomorphic to the real line or the circle, dropping those global axioms yields spaces such as the long line and the line with two origins.
