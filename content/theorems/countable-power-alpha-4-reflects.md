---
name: 'The countable power reflects $\alpha_4$'
kind: transfer
operator: countable-power
clauses:
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.Alpha.four_of_power_nat
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [$\alpha_4$](../properties/alpha-4.md), then so does $X$.

## Proof

The space $X$ [embeds as the constant sequences](countable-power-diagonal-embedding.md)
and [$\alpha_4$ passes to subspaces](alpha-properties-hereditary.md).
$\blacksquare$

## Notes

The converse [can fail](alpha-4-square-failure.md) even for a
countable Fréchet–Urysohn space. The countable power in this example
can also have [countable strong fan tightness](alpha-4-incompatible-fan-zfc.md).
