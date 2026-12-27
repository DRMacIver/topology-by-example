---
name: "Countable $k$-networks in products of $k_1$-Hausdorff spaces"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.k1-hausdorff, ~arg2.k1-hausdorff, ~arg1.countable-k-network, ~arg2.countable-k-network, result.countable-k-network]
status: lean
lean: TopologyByExample.CountableKNetwork.prod_of_k1
lean_proof: "fun h₁ h₂ h₃ h₄ ↦ TopologyByExample.CountableKNetwork.prod_of_k1"
---
## Statement

If $X$ and $Y$ are [$k_1$-Hausdorff](../properties/k1-hausdorff.md) spaces with
[countable $k$-networks](../properties/countable-k-network.md), then
so is their [product](../operators/product.md).

## Proof

The [product is $k_1$-Hausdorff](product-k1-hausdorff.md).
Its compact subspaces are compact Hausdorff and therefore regular.
Apply the [rectangle construction](compact-regular-product-countable-k-network.md). $\blacksquare$
