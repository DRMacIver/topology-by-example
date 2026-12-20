---
name: A strategic factor preserves selection for point targets
kind: transfer
operator: product
clauses:
  - [~arg1.strategically-menger, ~arg2.menger, result.menger]
  - [~arg1.menger, ~arg2.strategically-menger, result.menger]
  - [~arg1.strategically-rothberger, ~arg2.rothberger, result.rothberger]
  - [~arg1.rothberger, ~arg2.strategically-rothberger, result.rothberger]
  - [~arg1.strategically-menger, ~arg2.lindelof, result.lindelof]
  - [~arg1.lindelof, ~arg2.strategically-menger, result.lindelof]
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.prod_selection
lean_proof: >-
  ⟨TopologyByExample.CoverGames.TargetTransfers.prod_selection,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_selection g h),
  TopologyByExample.CoverGames.TargetTransfers.prod_selection,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_selection g h),
  TopologyByExample.CoverGames.TargetTransfers.prod_lindelof,
  TopologyByExample.CoverGames.TargetTransfers.prod_lindelof_right⟩
references:
  - source: dias-scheepers-2015-selective
    locator: 'Preprint, Corollaries 4.6 and 5.4'
---
## Statement

Let one factor of the [product](../operators/product.md) $X\times Y$ be
[strategically Menger](../properties/strategically-menger.md).
If the other is [Menger](../properties/menger.md),
then the product is Menger. If the other is
[Lindelöf](../properties/lindelof.md), then the product is Lindelöf.

If one factor is [strategically Rothberger](../properties/strategically-rothberger.md)
and the other is [Rothberger](../properties/rothberger.md),
then the product is Rothberger.

## Proof

If either factor is empty the product is empty and all three conclusions
hold. Otherwise take $X$ to be the strategic factor. Apply the [tree of plays](strategic-product-play.md) with the full
strategy on the first side. Use the selection rule on the second
side with the entire sequence visible. For countable subcovers use
countable responses on the second side and finite responses on the
first. Indeed a countable subcover can be chosen anew at each turn,
and conversely repeating one cover gives a countable subcover by
taking the union of the responses. Swapping the two factors gives
the other order. $\blacksquare$
