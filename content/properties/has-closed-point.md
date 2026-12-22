---
name: Has a closed point
aliases: []
role: secondary
counted: false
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
