---
name: Projecting a Cantor copy
kind: transfer
operator: product
clauses:
  - [~result.contains-cantor-set, ~arg1.t2, ~arg2.t2, arg1.contains-cantor-set, arg2.contains-cantor-set]
lean_proof: >-
  fun h _ _ ↦ TopologyByExample.ContainsCantorSet.of_prod h
status: lean
lean: TopologyByExample.ContainsCantorSet.of_prod
---
## Statement

If a [product](../operators/product.md) of two [Hausdorff](../properties/t2.md) spaces [contains a Cantor set](../properties/contains-cantor-set.md),
then at least one factor contains a Cantor set.

## Proof

One projection of the Cantor set is uncountable. Otherwise
the Cantor set would lie in the product of two countable sets.
By the [compact image theorem](no-cantor-countable-images.md),
the corresponding factor contains a Cantor set. $\blacksquare$
