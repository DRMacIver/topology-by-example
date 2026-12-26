---
name: The δ property inherited from the countable power
kind: transfer
operator: countable-power
clauses:
  - [~result.delta-space, arg1.delta-space]
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.of_countable_power
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [the Gerlits–Nagy δ property](../properties/delta-space.md), then so does $X$.

## Proof

The first coordinate projection is continuous and onto, since each point
is the first coordinate of a constant sequence. Use
[preservation by continuous images](gerlits-nagy-delta-image.md). $\blacksquare$
