---
name: Finite Cantor–Bendixson rank of a product
kind: transfer
operator: product
rule: iff-all
property: finite-cantor-bendixson-rank
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.product_finiteRank_iff
---
## Statement

For nonempty spaces $X,Y$, the [product](../operators/product.md) $X\times Y$ has
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) if and
only if both factors do.

## Proof

Both factors embed in the product. Each subspace derivative is contained in the
corresponding ambient derivative, since a nonisolated point remains nonisolated in
any larger subspace.

Conversely, suppose both factors have finite rank. For each point let its rank be the
last stage at which it belongs to the derivative, starting at stage zero. Each point
has a neighbourhood in which every other point has strictly smaller rank, since it is
isolated in that last derivative.

For a pair $(x,y)$ form the sum $k$ of the two point ranks. The product of the chosen
neighbourhoods contains only pairs of strictly smaller sum apart from $(x,y)$ itself.
By induction on $k$ all those other pairs have disappeared by stage $k$, so $(x,y)$
disappears by stage $k+1$. The sums are uniformly bounded, as required.
$\blacksquare$
