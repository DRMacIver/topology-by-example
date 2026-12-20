---
name: Compact targets on the interval cylinder over Fortissimo
kind: general
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.cylinder_compact
concerns:
  operators: [product]
  spaces: [fortissimo-aleph-one, unit-interval]
  properties: [strategically-k-rothberger, markov-k-menger]
---
## Statement

On the [Fortissimo cylinder](fortissimo-cylinder-point.md) $F\times I$
the second player can win the single-choice game for
[$k$-covers](../properties/strategically-k-rothberger.md) using the
[two prescribed covers](fortissimo-power-cover-pairs.md). Even with
finite replies, any winning schedule using only past and current
covers must allow access to some fixed cover infinitely often.

## Proof

On $F$ use the [two prescribed covers](fortissimo-power-cover-pairs.md).
On $I$ the Markov requirement is vacuous since no proper $k$-cover
exists. The [Markov summand theorem](target-games-markov-summand.md)
and [sum-product equivalence](target-games-sum-product.md) preserve
the schedule. Conversely a finite-choice rule on the cylinder passes
to $F$ by pulling covers back along the projection and lifting choices.
Each compact subset of $F$ is the projection of a compact subset in
the slice at zero, so this gives a win. The
[Fortissimo obstruction](fortissimo-target-obstruction.md) applies.
$\blacksquare$
