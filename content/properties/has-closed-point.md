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

Closed points correspond to minimal elements in the specialisation preorder (and to maximal ideals in the Zariski spectrum of a ring), so their existence is a basic finiteness and order-theoretic condition in non-T₁ topology. While every nonempty [T₁](t1.md) space has closed points everywhere, non-T₁ spaces can lack closed points altogether—for example, an infinite set with the right-ray topology. The property is dual to [having a generic point](has-generic-point.md) and separates [compact](compact.md) [T₀](t0.md) spaces from more general non-Hausdorff spaces.
