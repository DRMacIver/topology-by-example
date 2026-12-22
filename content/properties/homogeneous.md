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

Homogeneity captures the idea that every point of a space looks topologically identical to every other point, with no distinguished boundary, corner, or special point. Every space that [admits a topological group structure](admits-topological-group-structure.md) is homogeneous, as are connected manifolds without boundary and the [Cantor set](../spaces/cantor-set/index.md). In contrast, any space with both an isolated point and a non-isolated point, or any nontrivial [rigid](rigid.md) space, fails to be homogeneous.
