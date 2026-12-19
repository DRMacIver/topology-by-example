---
name: Nonempty products reflect the Reznichenko property
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.reznichenko, arg1.reznichenko]
  - [~result.reznichenko, arg2.reznichenko]
status: lean
lean: TopologyByExample.ReznichenkoSpace.factors
---
## Statement

If a nonempty [product](../operators/product.md) has the
[Reznichenko property](../properties/reznichenko.md),
so does each factor.

## Proof

Fixing a point of either factor embeds the other in the product.
Apply [heredity](reznichenko-hereditary.md). $\blacksquare$
