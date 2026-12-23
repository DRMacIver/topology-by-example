---
name: At least four points
aliases: []
role: secondary
cross_ids:
  pi-base: P000176
lean: 4 ≤ Cardinal.mk X
lean_invariant: TopologyByExample.SmallCardinalities.four_iff
forms:
  noun: at least four points
  predicate: has at least four points
  negation: has fewer than four points
  plural: have at least four points
  plural_negation: have fewer than four points
---
## Definition

A space $X$ has **at least four points** if $|X| \geq 4$.

## Motivation

Some properties hold in every sufficiently small space, so a result about them needs a lower bound on the number of points. For example, every space with at most three points is [aspherical](../theorems/not-at-least-four-points-implies-aspherical.md), and every [connected space with at most three points is biconnected](../theorems/connected-not-at-least-four-points-implies-biconnected.md). The second result fails for the indiscrete space with four points, which is the union of two disjoint connected pairs. The condition is slightly stronger than having [at least three points](../theorems/at-least-four-points-implies-at-least-three-points.md).
