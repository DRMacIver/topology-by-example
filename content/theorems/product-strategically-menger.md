---
name: Strategically Menger products
kind: transfer
operator: product
rule: iff-all
property: strategically-menger
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CoverGames.TargetTransfers.prod_history
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.prod_history_iff
references:
  - source: dias-scheepers-2015-selective
    locator: 'Preprint, Proposition 5.1'
---
## Statement

If both factors are [strategically Menger](../properties/strategically-menger.md),
their [product](../operators/product.md) $X\times Y$ is strategically Menger.
Conversely, if both factors are nonempty and the product has the property,
both factors have it.

## Proof

*From factors to the product.* If a factor is empty, the product is
empty and the assertion is immediate. Apply the [tree of plays](strategic-product-play.md)
with finite choices to the ordinary open cover games.

*From the product to the factors.* Both projections are onto by
nonemptiness. Pull back the covers of a factor and lift each selected
set to its original member. Covering the product covers every point of
the factor by surjectivity.
Only the current offer is needed to lift the replies. $\blacksquare$
