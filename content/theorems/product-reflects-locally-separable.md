---
name: "Local separability on the factors of a product"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.locally-separable, arg1.locally-separable]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.LocallySeparableSpace.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.LocallySeparableSpace.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
is [locally separable](../properties/locally-separable.md), then $X$ is [locally separable](../properties/locally-separable.md).
The same holds with the factors exchanged.

## Proof

The first projection is a [continuous open surjection](open-image-locally-separable.md)
when $Y$ is nonempty. $\blacksquare$
