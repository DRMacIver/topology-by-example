---
name: "The local Lindelöf property on the factors of a product"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.locally-lindelof, arg1.locally-lindelof]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.LocallyLindelofSpace.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.LocallyLindelofSpace.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
is [locally Lindelöf](../properties/locally-lindelof.md), then $X$ is [locally Lindelöf](../properties/locally-lindelof.md).
The same holds with the factors exchanged.

## Proof

The first projection is a [continuous open surjection](open-image-locally-lindelof.md)
when $Y$ is nonempty. $\blacksquare$
