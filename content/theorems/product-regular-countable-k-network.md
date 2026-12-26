---
name: "Countable $k$-networks in products of regular spaces"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.regular, ~arg2.regular, ~arg1.countable-k-network, ~arg2.countable-k-network, result.countable-k-network]
status: lean
lean: TopologyByExample.CountableKNetwork.prod
lean_proof: "fun h₁ h₂ h₃ h₄ ↦ TopologyByExample.CountableKNetwork.prod"
---
## Statement

If $X$ and $Y$ are [regular](../properties/regular.md) spaces with
[countable $k$-networks](../properties/countable-k-network.md), then
so is their [product](../operators/product.md).

## Proof

The product is regular and regularity passes to all its subspaces.
Apply the [rectangle construction](compact-regular-product-countable-k-network.md). $\blacksquare$
