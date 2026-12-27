---
name: 'Lindelöfness of a coloured product'
order: 10
status: lean
lean: TopologyByExample.MichaelScale.Pair.criterion
---
## Statement

The product $\prod_{j\in I}M_{c(j)}$ is Lindelöf exactly when $I$
is finite and $c$ is constant.

## Proof

*Finite products of one colour.* Each such product is
[Scheepers](obstruction.md), hence Lindelöf.

*Necessity.* If both colours occur, project onto one coordinate of each colour.
The [mixed product](mixed.md) is not Lindelöf. An infinite power of a single factor contains a closed copy of the product with Baire space
as in the [normality argument](normality.md). This closed subspace
[is not Lindelöf](../../michael-scale-powers/results/baire-product.md). $\blacksquare$
