---
name: 'Total countable compactness of a product'
kind: transfer
operator: product
rule: iff-all
property: totally-countably-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.TotallyCountablyCompactSpace.prod
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.prod_iff
---
## Statement

If $X$ and $Y$ are [totally countably compact](../properties/totally-countably-compact.md),
then so is $X\times Y$. The converse holds when both factors are nonempty.

## Proof

*From the factors to the product.* Pass to a subsequence whose second
coordinates lie in a compact set, then to a further subsequence whose first
coordinates lie in a compact set. Their product is compact and contains the
resulting subsequence.

*From the product to the factors.* For nonempty factors the projections
are [continuous surjections](totally-countably-compact-continuous-images.md). $\blacksquare$
