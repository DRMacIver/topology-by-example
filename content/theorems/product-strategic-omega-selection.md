---
name: A strategic factor preserves selection for finite targets
kind: transfer
operator: product
clauses:
  - [~arg1.strategically-menger, ~arg2.omega-menger, result.omega-menger]
  - [~arg1.omega-menger, ~arg2.strategically-menger, result.omega-menger]
  - [~arg1.strategically-rothberger, ~arg2.omega-rothberger, result.omega-rothberger]
  - [~arg1.omega-rothberger, ~arg2.strategically-rothberger, result.omega-rothberger]
  - [~arg1.strategically-menger, ~arg2.omega-lindelof, result.omega-lindelof]
  - [~arg1.omega-lindelof, ~arg2.strategically-menger, result.omega-lindelof]
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.prod_omega
lean_proof: >-
  ⟨TopologyByExample.CoverGames.TargetTransfers.prod_omega,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_omega g h),
  TopologyByExample.CoverGames.TargetTransfers.prod_omega,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_omega g h),
  TopologyByExample.CoverGames.TargetTransfers.prod_omega_countable,
  fun h g ↦ (TopologyByExample.CoverGames.countableSubcover_iff (Homeomorph.prodComm Y X)).mp (TopologyByExample.CoverGames.TargetTransfers.prod_omega_countable g h)⟩
references:
  - source: dias-scheepers-2015-selective
    locator: 'Preprint, Corollaries 4.9 and 5.5'
    note: 'The product result with a strategic finite-target factor.'
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, Theorem 4.5'
    note: 'Equivalence of the strategic ordinary and finite-target games for both response sizes.'
---
## Statement

Let one factor of the [product](../operators/product.md) $X\times Y$ be
[strategically Menger](../properties/strategically-menger.md).
If the other is [$\omega$-Menger](../properties/omega-menger.md),
then the product is $\omega$-Menger. If the other is
[$\omega$-Lindelöf](../properties/omega-lindelof.md), then the product is $\omega$-Lindelöf.

If one factor is [strategically Rothberger](../properties/strategically-rothberger.md)
and the other is [$\omega$-Rothberger](../properties/omega-rothberger.md),
then the product is $\omega$-Rothberger.

## Proof

If either factor is empty the product is empty and all three conclusions
hold. Otherwise take $X$ to be the strategic factor. The strategies
for [finite](strategically-menger-implies-omega-menger.md) and
[single](strategically-rothberger-implies-omega-rothberger.md)
responses extend from ordinary covers to $\omega$-covers with full
history by the tuple constructions.
Use the [upper Vietoris correspondence](scheduled-upper-vietoris.md)
for finite targets. The [description of the product game](target-games-product.md)
reduces the problem to point games on a product.
Apply the [tree of plays](strategic-product-play.md) with the full
strategy on the first side. Use the selection rule on the second
side with the entire sequence visible. For countable subcovers use
countable responses on the second side and finite responses on the
first. Indeed a countable subcover can be chosen anew at each turn,
and conversely repeating one cover gives a countable subcover by
taking the union of the responses. Swapping the two factors gives
the other order. $\blacksquare$
