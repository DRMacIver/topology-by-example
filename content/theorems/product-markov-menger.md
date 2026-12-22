---
name: Markov Menger products
kind: transfer
operator: product
rule: iff-all
property: markov-menger
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CoverGames.TargetTransfers.prod_markov
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.prod_markov_iff
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, Corollary 4.19'
---
## Statement

If both factors are [Markov Menger](../properties/markov-menger.md),
their [product](../operators/product.md) $X\times Y$ is Markov Menger.
Conversely, if both factors are nonempty and the product has the property,
both factors have it.

## Proof

*From factors to the product.* If a factor is empty, the product is
empty and the assertion is immediate. Apply the [Markov region argument](markov-product-regions.md)
with finite choices to the ordinary open cover games.

*From the product to the factors.* Both projections are onto by
nonemptiness. Pull back the covers of a factor and lift each selected
set to its original member. Covering the product covers every point of
the factor by surjectivity.
Only the current offer is needed to lift the replies. $\blacksquare$
