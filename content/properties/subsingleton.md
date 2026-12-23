---
name: At most one point
aliases: [subsingleton]
role: secondary
cross_ids:
  pi-base: ~P000125
lean: Subsingleton X
lean_invariant: TopologyByExample.Homeomorph.subsingleton_iff
forms:
  noun: at most one point
  predicate: has at most one point
  negation: has at least two points
  plural: have at most one point
  plural_negation: have at least two points
---
## Definition

A space $X$ **has at most one point** if any two points $x, y \in X$ are equal.
So $X$ is either empty or consists of a single point.

## Motivation

The spaces with at most one point are the empty space and the one-point space. They satisfy nearly every separation and compactness condition for trivial reasons, so they appear as the exceptional case, or the only case, of many results. For example, a [discrete connected space](../theorems/discrete-connected-implies-subsingleton.md) has at most one point, and so has an [indiscrete T₀ space](../theorems/indiscrete-t0-implies-subsingleton.md) and a [homogeneous rigid space](../theorems/homogeneous-rigid-implies-subsingleton.md).
