---
name: "Countable $k$-networks on factors"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~result.countable-k-network, arg1.countable-k-network]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.CountableKNetwork.of_prod_left
lean_proof: "fun h ↦ TopologyByExample.CountableKNetwork.of_prod_left (Y := Y)"
---
## Statement

Suppose $Y$ is nonempty. If the [product](../operators/product.md) $X\times Y$
has a [countable $k$-network](../properties/countable-k-network.md), then so does
$X$. The same holds with the factors exchanged.

## Proof

Choose $y\in Y$ and intersect the network with $X\times\{y\}$.
A compact set in this copy is compact in the product, and every open set in it
is the trace of an open set in the product. A finite cover by network members
in the ambient open set thus restricts to the desired finite cover. $\blacksquare$
