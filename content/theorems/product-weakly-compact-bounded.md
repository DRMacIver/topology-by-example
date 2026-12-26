---
name: 'Weak compact-boundedness of a product'
kind: transfer
operator: product
rule: iff-all
property: weakly-compact-bounded
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.WeaklyCompactBoundedSpace.prod
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.prod_iff
---
## Statement

If $X$ and $Y$ are [weakly compact-bounded](../properties/weakly-compact-bounded.md),
then so is $X\times Y$. The converse holds for nonempty factors.

## Proof

*From the factors to the product.* Choose nonempty open rectangles
$U_n\times V_n$ inside the given open sets. Take a compact set $K$
meeting infinitely many $U_n$, then a compact set $L$ meeting infinitely
many of the corresponding $V_n$. Thus $K\times L$ meets infinitely many
rectangles.

*From the product to the factors.* For nonempty factors the projections
are [continuous surjections](weakly-compact-bounded-dense-images.md). $\blacksquare$
