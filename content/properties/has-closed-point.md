---
name: Has a closed point
aliases: []
role: secondary
cross_ids:
  pi-base: P000107
lean: TopologyByExample.HasClosedPoint X
lean_invariant: TopologyByExample.Homeomorph.hasClosedPoint_iff
forms:
  noun: closed point
  predicate: has a closed point
  negation: has no closed point
  plural: have a closed point
  plural_negation: have no closed point
---
## Definition

A point $x$ of a topological space $X$ is *closed* if the singleton $\{x\}$ is a
closed set. A space **has a closed point** if at least one of its points is
closed. In particular, the empty space has no closed point, while every nonempty
[T₁](t1.md) space and every nonempty [compact](compact.md) [T₀](t0.md) space
has a closed point.

## Motivation

A closed point is a minimal element of the [specialisation preorder](../glossary/specialisation-preorder.md) with no other point indistinguishable from it. In a nonempty [T₁](t1.md) space every point is closed, so the property is of interest for spaces with weaker separation. Every nonempty [compact T₀](../theorems/compact-t0-nonempty-implies-has-closed-point.md) space has a closed point, which gives a way to choose a point with special properties. The [right order topology on the reals](../spaces/right-order-reals/index.md) is T₀ but has no closed point.
