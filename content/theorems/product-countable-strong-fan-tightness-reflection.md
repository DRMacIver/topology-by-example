---
name: Nonempty products reflect countable strong fan tightness
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.countable-strong-fan-tightness, arg1.countable-strong-fan-tightness]
  - [~result.countable-strong-fan-tightness, arg2.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.factors
---
## Statement

If a nonempty [product](../operators/product.md) $X\times Y$ has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md),
so does each factor.

## Proof

Fixing a point of either factor embeds the other in the product.
Apply [heredity](fan-tightness-hereditary.md) to these copies. $\blacksquare$
