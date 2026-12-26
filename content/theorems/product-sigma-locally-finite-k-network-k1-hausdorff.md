---
name: Products with σ-locally finite $k$-networks and a $k_1$-Hausdorff factor
kind: transfer
operator: product
exchange: true
clauses:
  - [~arg1.sigma-locally-finite-k-network, ~arg2.sigma-locally-finite-k-network, ~arg2.k1-hausdorff, result.sigma-locally-finite-k-network]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.product_of_k1Hausdorff
---
## Statement

If $X$ and $Y$ both have
[σ-locally finite $k$-networks](../properties/sigma-locally-finite-k-network.md)
and at least one is [$k_1$-Hausdorff](../properties/k1-hausdorff.md),
their [product](../operators/product.md) has a σ-locally finite $k$-network.

## Proof

By the [compact fibre argument](product-countable-k-network-k1-hausdorff.md),
the rectangles formed from the two networks give a $k$-network.
The finite covers of compact sets in that argument require no
countability of the original networks.

For each pair of locally finite layers take all rectangles with sides
in those layers. At each point choose a neighbourhood in each factor
meeting just finitely many members of the corresponding layer. The
product neighbourhood then meets only finitely many of these
rectangles. There are countably many pairs of layers. $\blacksquare$
