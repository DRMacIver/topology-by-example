---
name: Compact sets lie in plane stages
status: lean
lean: TopologyByExample.GoodManifold.compact_in_plane
order: 10
---
## Statement

Every compact subset of Good’s Dowker manifold lies in an open subspace
homeomorphic to the plane.

## Proof

The [stages](../index.md) $X_\alpha$ form an increasing open cover.
A compact set lies in the union of finitely many of them, and hence
in the stage with the largest of those indices. For the empty set use
$X_0$. Every stage is homeomorphic to $\mathbb R^2$. $\blacksquare$
