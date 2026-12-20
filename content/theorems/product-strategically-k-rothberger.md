---
name: Strategically k-Rothberger products
kind: transfer
operator: product
rule: iff-all
property: strategically-k-rothberger
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CoverGames.TargetTransfers.prod_history
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.prod_history_iff
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, Theorem 4.25'
---
## Statement

If both factors are [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md),
their [product](../operators/product.md) $X\times Y$ is strategically $k$-Rothberger.
Conversely, if both factors are nonempty and the product has the property,
both factors have it.

## Proof

*From factors to the product.* If a factor is empty, the product is
empty and the assertion is immediate. Use the [upper Vietoris game](scheduled-upper-vietoris.md)
on the compact subsets of each factor, including the empty set.
Combine the two point strategies by the [tree of plays](strategic-product-play.md)
with one choice per turn. The [description of the product game](target-games-product.md)
gives the result.

*From the product to the factors.* Both projections are onto by
nonemptiness. Pull back the covers of a factor and lift each selected
set to its original member. Compact subsets of the product have compact
projections, so these pullbacks are $k$-covers. Every compact subset of
the factor occurs as the projection of a compact set in a slice.
Only the current offer is needed to lift the replies. $\blacksquare$
