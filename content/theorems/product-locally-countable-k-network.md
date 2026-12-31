---
name: 'Local countable $k$-networks in products'
kind: transfer
operator: product
rule: all-implies
property: locally-countable-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.product
---
## Statement

If both factors [locally have a countable $k$-network](../properties/locally-countable-k-network.md),
so does their [product](../operators/product.md).

## Proof

Choose a neighbourhood with a countable $k$-network in each factor.
Their product is a neighbourhood of the pair, and it
[has a countable $k$-network](products-preserve-countable-k-networks.md).
$\blacksquare$
