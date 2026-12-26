---
name: Products of spaces with σ-locally finite $k$-networks when one factor is R₁
kind: transfer
operator: product
exchange: true
clauses:
  - [~arg1.sigma-locally-finite-k-network, ~arg2.sigma-locally-finite-k-network, ~arg2.r1, result.sigma-locally-finite-k-network]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.product_of_r1
---
## Statement

If $X$ and $Y$ both have
[σ-locally finite $k$-networks](../properties/sigma-locally-finite-k-network.md)
and at least one is [R₁](../properties/r1.md), their
[product](../operators/product.md) has a σ-locally finite $k$-network.

## Proof

Suppose first that $Y$ is Hausdorff. Products of members of the
two $k$-networks form a $k$-network by the
[compact fibre argument](product-countable-k-network.md), which
uses only the finite covering property of each network.

Group these rectangles by the pair of locally finite families their
two factors come from. There are countably many such pairs. For a
fixed pair and any point $(x,y)$, choose neighbourhoods of $x$ and
$y$ meeting only finitely many members of the respective families.
Their product meets only finitely many rectangles in the group.

If $Y$ is R₁, its Kolmogorov quotient $Q$ is
[Hausdorff](kolmogorov-quotient-r1.md) and has a
[σ-locally finite $k$-network](kolmogorov-quotient-sigma-locally-finite-k-network.md).
As in the countable case, pull back the network on $X\times Q$
along $X\times Y\to X\times Q$. Each locally finite family remains
locally finite by continuity. The factors may be interchanged.
$\blacksquare$
