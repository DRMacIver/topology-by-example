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

This condition excludes the empty space, the one-point spaces and the two-point spaces, where many properties hold for trivial reasons. A [connected space with a cut point](../theorems/has-cut-point-implies-at-least-three-points.md) must have at least three points. Among [discrete](discrete.md) spaces it is the bound at which symmetries stop commuting: a discrete space has an [abelian homeomorphism group](abelian-homeomorphism-group.md) when it has [at most two points](../theorems/discrete-lt-three-implies-abelian-homeomorphism-group.md), and not when it has [three or more](../theorems/discrete-ge-three-implies-not-abelian-homeomorphism-group.md).
