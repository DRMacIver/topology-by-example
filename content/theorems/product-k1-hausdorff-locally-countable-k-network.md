---
name: "Local countable $k$-networks in products of $k_1$-Hausdorff spaces"
kind: transfer
operator: product
lean_universe: shared
clauses:
  - [~arg1.k1-hausdorff, ~arg2.k1-hausdorff, ~arg1.locally-countable-k-network, ~arg2.locally-countable-k-network, result.locally-countable-k-network]
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.prod_of_k1
lean_proof: "fun h₁ h₂ h₃ h₄ ↦ TopologyByExample.LocallyCountableKNetwork.prod_of_k1"
---
## Statement

If $X$ and $Y$ are [$k_1$-Hausdorff](../properties/k1-hausdorff.md) and both
[locally have a countable $k$-network](../properties/locally-countable-k-network.md),
then their [product](../operators/product.md) [locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Take neighbourhoods of both coordinates with countable $k$-networks.
They inherit the [$k_1$-Hausdorff property](subspace-k1-hausdorff.md). The product of the neighbourhoods
therefore has a [countable $k$-network](product-k1-hausdorff-countable-k-network.md)
and is a neighbourhood of the pair. $\blacksquare$
