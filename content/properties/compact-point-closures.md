---
name: Compact point closures
role: secondary
counted: false
lean: TopologyByExample.CompactPointClosures (X)
lean_invariant: TopologyByExample.CompactPointClosures.congr
forms:
  noun: compact point closures
  predicate: has compact point closures
  negation: does not have compact point closures
  plural: have compact point closures
  plural_negation: do not have compact point closures
---
## Definition

A space $X$ has **compact point closures** if $\overline{\{x\}}$ is
[compact](compact.md) for every $x\in X$.

## Motivation

[Finite-dimensional spaces with the fixed-point property have compact point closures](../theorems/finite-dimension-fixed-point-closures.md).
In such a space each point specialises to a closed point, and the closure of
each point contains only finitely many closed points. In any open cover of
that closure, [one member for each of these closed points suffices](../theorems/finite-dimensional-compact-point-closures.md).
In [dimension at most one](dim-at-most-one.md), compact point closures and
[local homotopy of parallel paths](local-path-homotopy.md) together give
[partial lifts of the fundamental groups](../theorems/order-two-partial-lifts-compact-point-closures.md).
