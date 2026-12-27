---
name: "The local countable chain condition on the factors of a product"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.locally-ccc, arg1.locally-ccc]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.LocallyCCCSpace.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.LocallyCCCSpace.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
satisfies [the local countable chain condition](../properties/locally-ccc.md), then $X$ satisfies [the local countable chain condition](../properties/locally-ccc.md).
The same holds with the factors exchanged.

## Proof

The first projection is a [continuous open surjection](open-image-locally-ccc.md)
when $Y$ is nonempty. $\blacksquare$
