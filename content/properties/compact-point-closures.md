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

In a finite-dimensional space the [fixed-point property](../theorems/finite-dimension-fixed-point-closures.md)
makes every point closure compact. Each point specialises to a closed point.
In any open cover of its closure, [one member for each of the finitely many closed points suffices](../theorems/finite-dimensional-compact-point-closures.md). In dimension at most one, compact point closures
allow [local information about paths to control the fundamental group](../theorems/order-two-partial-lifts-compact-point-closures.md).
