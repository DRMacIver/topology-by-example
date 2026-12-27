---
name: "Local second countability on the factors of a product"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.locally-second-countable, arg1.locally-second-countable]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.LocallySecondCountableSpace.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
is [locally second countable](../properties/locally-second-countable.md), then $X$ is [locally second countable](../properties/locally-second-countable.md).
The same holds with the factors exchanged.

## Proof

The first projection is a [continuous open surjection](open-image-locally-second-countable.md)
when $Y$ is nonempty. $\blacksquare$
