---
name: Nonempty products reflect countable fan tightness
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.countable-fan-tightness, arg1.countable-fan-tightness]
  - [~result.countable-fan-tightness, arg2.countable-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.factors
---
## Statement

If a nonempty [product](../operators/product.md) $X\times Y$ has
[countable fan tightness](../properties/countable-fan-tightness.md),
so does each factor.

## Proof

Fixing a point of either factor embeds the other in the product.
Apply [heredity](fan-tightness-hereditary.md) to these copies. $\blacksquare$
