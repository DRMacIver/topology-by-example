---
name: Empty
aliases: ['Cardinality zero']
role: secondary
cross_ids:
  pi-base: P000137
lean: IsEmpty X
lean_invariant: TopologyByExample.Homeomorph.isEmpty_iff
forms:
  adjective: empty
  predicate: is empty
  negation: is nonempty
  plural: are empty
  plural_negation: are nonempty
---
## Definition

A space $X$ is **empty** if it has no points.

## Motivation

The empty space satisfies every condition of the form "for every point", so it often has to be excluded from a theorem or treated separately. For instance, the empty space is [locally 1-Euclidean](../theorems/empty-implies-locally-one-euclidean.md) and a [topological manifold](../theorems/empty-space-implies-topological-manifold.md), but it is not [simply connected](simply-connected.md) or [contractible](contractible.md).
