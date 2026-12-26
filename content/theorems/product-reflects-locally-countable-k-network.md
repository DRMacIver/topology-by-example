---
name: "Local countable $k$-networks on the factors of a product"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.locally-countable-k-network, arg1.locally-countable-k-network]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.LocallyCountableKNetwork.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
[locally has a countable $k$-network](../properties/locally-countable-k-network.md), then $X$ [locally has a countable $k$-network](../properties/locally-countable-k-network.md).
The same holds with the factors exchanged.

## Proof

Fix a point $y\in Y$. The map $x\mapsto(x,y)$ embeds $X$ as a
[subspace](subspace-locally-countable-k-network.md) of the product. $\blacksquare$
