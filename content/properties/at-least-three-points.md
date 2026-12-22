---
name: At least three points
aliases: []
role: secondary
cross_ids:
  pi-base: P000175
lean: 3 ≤ Cardinal.mk X
lean_invariant: TopologyByExample.SmallCardinalities.three_iff
forms:
  noun: at least three points
  predicate: has at least three points
  negation: has fewer than three points
  plural: have at least three points
  plural_negation: have fewer than three points
---
## Definition

A space $X$ has **at least three points** if $|X| \geq 3$.

## Motivation

Having at least three points is a small cardinality threshold that excludes the empty space, one-point spaces, and two-point spaces such as the Sierpiński space and the two-point discrete or indiscrete spaces. Many properties—such as being non-degenerate for certain separation axioms, connectedness variants, or symmetry conditions—behave trivially on spaces of size at most two. It sits just below [at least four points](at-least-four-points.md) as a standard hypothesis for ruling out tiny edge cases.
