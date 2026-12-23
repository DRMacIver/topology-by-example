---
name: Homogeneous
aliases: [topologically homogeneous]
role: secondary
cross_ids:
  pi-base: P000086
lean: TopologyByExample.HomogeneousSpace X
lean_invariant: TopologyByExample.Homeomorph.homogeneousSpace_iff
forms:
  adjective: homogeneous
  predicate: is homogeneous
  negation: is not homogeneous
  plural: are homogeneous
  plural_negation: are not homogeneous
---
## Definition

A space $X$ is **homogeneous** if for every pair of points $x, y \in X$ there
exists a homeomorphism $h : X \to X$ such that $h(x) = y$.

In particular, the empty space and every one-point space are homogeneous.

## Motivation

A homogeneous space looks the same from each of its points. Every space that [admits a topological group structure](admits-topological-group-structure.md) is homogeneous, and so are the [circle](../spaces/circle/index.md) and the [Cantor set](../spaces/cantor-set/index.md). Homogeneity turns local information into global information: a [homogeneous scattered space is discrete](../theorems/homogeneous-scattered-implies-discrete.md), and a [homogeneous space of second category is a Baire space](../theorems/homogeneous-second-category-implies-baire.md). The [unit interval](../spaces/unit-interval/index.md) is not homogeneous, because of its endpoints.
