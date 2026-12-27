---
name: "Local countable networks on the factors of a product"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.locally-countable-network, arg1.locally-countable-network]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.LocallyCountableNetwork.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.LocallyCountableNetwork.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
[locally has a countable network](../properties/locally-countable-network.md), then $X$ [locally has a countable network](../properties/locally-countable-network.md).
The same holds with the factors exchanged.

## Proof

The first projection is a [continuous open surjection](open-image-locally-countable-network.md)
when $Y$ is nonempty. $\blacksquare$
