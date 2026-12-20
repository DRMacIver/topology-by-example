---
name: A strategic summand preserves selection for compact targets
kind: transfer
operator: sum
clauses:
  - [~arg1.strategically-k-menger, ~arg2.k-menger, result.k-menger]
  - [~arg1.k-menger, ~arg2.strategically-k-menger, result.k-menger]
  - [~arg1.strategically-k-rothberger, ~arg2.k-rothberger, result.k-rothberger]
  - [~arg1.k-rothberger, ~arg2.strategically-k-rothberger, result.k-rothberger]
  - [~arg1.strategically-k-menger, ~arg2.k-lindelof, result.k-lindelof]
  - [~arg1.k-lindelof, ~arg2.strategically-k-menger, result.k-lindelof]
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.sum_selection
lean_proof: >-
  ⟨TopologyByExample.CoverGames.TargetTransfers.sum_selection,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_selection g h),
  TopologyByExample.CoverGames.TargetTransfers.sum_selection,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_selection g h),
  TopologyByExample.CoverGames.TargetTransfers.sum_countable,
  fun h g ↦ (TopologyByExample.CoverGames.countableSubcover_iff (Homeomorph.sumComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.sum_countable g h)⟩
---
## Statement

Let one summand of the [disjoint sum](../operators/sum.md) $X\sqcup Y$ be
[strategically $k$-Menger](../properties/strategically-k-menger.md).
If the other is [$k$-Menger](../properties/k-menger.md),
then the disjoint sum is $k$-Menger. If the other is
[$k$-Lindelöf](../properties/k-lindelof.md), then the disjoint sum is $k$-Lindelöf.

If one summand is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md)
and the other is [$k$-Rothberger](../properties/k-rothberger.md),
then the disjoint sum is $k$-Rothberger.

## Proof

Take $X$ to be the strategic summand. Use the [upper Vietoris correspondence](scheduled-upper-vietoris.md)
for compact targets. The [description of the disjoint sum game](target-games-sum.md)
reduces the problem to point games on a product.
Apply the [tree of plays](strategic-product-play.md) with the full
strategy on the first side. Use the selection rule on the second
side with the entire sequence visible. For countable subcovers use
countable responses on the second side and finite responses on the
first. Indeed a countable subcover can be chosen anew at each turn,
and conversely repeating one cover gives a countable subcover by
taking the union of the responses. Swapping the two summands gives
the other order. $\blacksquare$
