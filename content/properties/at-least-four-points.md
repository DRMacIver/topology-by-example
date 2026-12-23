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

Small cardinality thresholds separate degenerate finite examples from spaces with enough points to exhibit nontrivial topological or combinatorial behaviour. Having at least four points is strictly stronger than having [at least three points](at-least-three-points.md) and rules out the empty, one-, two-, and three-point spaces, which often satisfy separation, connectedness, or symmetry properties vacuously. It is used as a clean side condition in theorems where a conclusion fails only on spaces of size at most three.
