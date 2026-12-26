---
name: Products with countable $k$-networks and a $k_1$-Hausdorff factor
kind: transfer
operator: product
exchange: true
clauses:
  - [~arg1.countable-k-network, ~arg2.countable-k-network, ~arg2.k1-hausdorff, result.countable-k-network]
status: lean
lean: TopologyByExample.CountableKNetwork.product_of_k1Hausdorff
---
## Statement

If $X$ and $Y$ both have
[countable $k$-networks](../properties/countable-k-network.md)
and at least one is [$k_1$-Hausdorff](../properties/k1-hausdorff.md),
their [product](../operators/product.md) has a countable $k$-network.

## Proof

Suppose $Y$ is $k_1$-Hausdorff. Apply the
[compact fibre argument](product-countable-k-network.md) to a compact
set $K$ lying in an open set $U\subseteq X\times Y$. The argument
that products of network members form a $k$-network uses two facts
about the second factor.

First, [compact subsets of $Y$ are closed](k1-hausdorff-implies-kc-space.md).
This applies to singletons, ensuring compactness of the fibres, and to
the projections of the compact sets left after removing open cylinders.
It also ensures that restricting $K$ to a compact set of second
coordinates gives a compact set.

Second, the projection of $K$ to $Y$ is compact Hausdorff, so in it
each point has arbitrarily small compact neighbourhoods. This follows
directly from the $k_1$-Hausdorff hypothesis. The same rectangles
therefore suffice. There are only countably many of them, and we may
interchange the two factors. $\blacksquare$
