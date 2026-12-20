---
name: A strategic factor preserves selection for compact targets
kind: transfer
operator: product
clauses:
  - [~arg1.strategically-k-menger, ~arg2.k-menger, result.k-menger]
  - [~arg1.k-menger, ~arg2.strategically-k-menger, result.k-menger]
  - [~arg1.strategically-k-rothberger, ~arg2.k-rothberger, result.k-rothberger]
  - [~arg1.k-rothberger, ~arg2.strategically-k-rothberger, result.k-rothberger]
  - [~arg1.strategically-k-menger, ~arg2.k-lindelof, result.k-lindelof]
  - [~arg1.k-lindelof, ~arg2.strategically-k-menger, result.k-lindelof]
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.prod_selection
lean_proof: >-
  ⟨TopologyByExample.CoverGames.TargetTransfers.prod_selection,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_selection g h),
  TopologyByExample.CoverGames.TargetTransfers.prod_selection,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_selection g h),
  TopologyByExample.CoverGames.TargetTransfers.prod_countable,
  fun h g ↦ (TopologyByExample.CoverGames.countableSubcover_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_countable g h)⟩
---
## Statement

Let one factor of the [product](../operators/product.md) $X\times Y$ be
[strategically $k$-Menger](../properties/strategically-k-menger.md).
If the other is [$k$-Menger](../properties/k-menger.md),
then the product is $k$-Menger. If the other is
[$k$-Lindelöf](../properties/k-lindelof.md), then the product is $k$-Lindelöf.

If one factor is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md)
and the other is [$k$-Rothberger](../properties/k-rothberger.md),
then the product is $k$-Rothberger.

## Proof

If either factor is empty the product is empty and all three conclusions
hold. Otherwise take $X$ to be the strategic factor. Use the [upper Vietoris correspondence](scheduled-upper-vietoris.md)
for compact targets. The [description of the product game](target-games-product.md)
reduces the problem to point games on a product.
Apply the [tree of plays](strategic-product-play.md) with the full
strategy on the first side. Use the selection rule on the second
side with the entire sequence visible. For countable subcovers use
countable responses on the second side and finite responses on the
first. Indeed a countable subcover can be chosen anew at each turn,
and conversely repeating one cover gives a countable subcover by
taking the union of the responses. Swapping the two factors gives
the other order. $\blacksquare$
