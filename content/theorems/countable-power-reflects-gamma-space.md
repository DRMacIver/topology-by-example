---
name: The γ property inherited from the countable power
kind: transfer
operator: countable-power
clauses:
  - [~result.gamma-space, arg1.gamma-space]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_countable_power
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [the Gerlits–Nagy γ property](../properties/gamma-space.md), then so does $X$.

## Proof

The first coordinate projection is continuous and onto, since each point
is the first coordinate of a constant sequence. Use
[preservation by continuous images](gerlits-nagy-continuous-image.md). $\blacksquare$
