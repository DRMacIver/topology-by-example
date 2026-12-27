---
name: 'Compact-boundedness of a product'
kind: transfer
operator: product
rule: iff-all
property: compact-bounded
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactBoundedSpace.prod
status: lean
lean: TopologyByExample.CompactBoundedSpace.prod_iff
---
## Statement

If $X$ and $Y$ are [compact-bounded](../properties/compact-bounded.md),
then so is $X\times Y$. The converse holds for nonempty factors.

## Proof

*From the factors to the product.* Choose nonempty open rectangles
$U_n\times V_n$ inside the given open sets. Take compact sets $K$ and $L$
meeting all the $U_n$ and all the $V_n$ respectively. Their product meets
every rectangle.

*From the product to the factors.* For nonempty factors the projections
are [continuous surjections](compact-bounded-dense-images.md). $\blacksquare$
