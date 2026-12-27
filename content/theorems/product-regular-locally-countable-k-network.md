---
name: "Local countable $k$-networks in products of regular spaces"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.regular, ~arg2.regular, ~arg1.locally-countable-k-network, ~arg2.locally-countable-k-network, result.locally-countable-k-network]
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.prod
lean_proof: "fun h₁ h₂ h₃ h₄ ↦ TopologyByExample.LocallyCountableKNetwork.prod"
---
## Statement

If $X$ and $Y$ are [regular](../properties/regular.md) and both
[locally have a countable $k$-network](../properties/locally-countable-k-network.md),
then their [product](../operators/product.md) [locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Take neighbourhoods of both coordinates with countable $k$-networks.
They inherit regularity. The product of the neighbourhoods
therefore has a [countable $k$-network](product-regular-countable-k-network.md)
and is a neighbourhood of the pair. $\blacksquare$
