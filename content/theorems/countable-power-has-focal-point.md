---
name: Focal points in countable powers
kind: transfer
operator: countable-power
rule: iff-all
property: has-focal-point
status: lean
lean: TopologyByExample.HasFocalPoint.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ has a [focal point](../properties/has-focal-point.md) if and only if $X$ does.

## Proof

A projection sends a focal point to one because it is a continuous
surjection. Conversely a constant sequence at a focal point is focal.
Every basic neighbourhood of this sequence has the whole space
in each coordinate. $\blacksquare$
