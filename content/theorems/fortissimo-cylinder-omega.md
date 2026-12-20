---
name: Finite targets on the interval cylinder over Fortissimo
kind: general
status: lean
lean: TopologyByExample.CoverGames.TargetTransfers.cylinder_omega
concerns:
  operators: [product]
  spaces: [fortissimo-aleph-one, unit-interval]
  properties: [omega-menger, omega-rothberger, 2-markov-menger]
---
## Statement

For [$\omega$-covers](../properties/omega-menger.md) on the
[Fortissimo cylinder](fortissimo-cylinder-point.md) $F\times I$,
the second player wins with finite replies using the
[two prescribed covers](fortissimo-power-cover-pairs.md).
Single replies fail even for sequences fixed in advance.
Every winning finite-choice schedule using only past and current
covers makes some fixed cover available infinitely often.

## Proof

Single replies would imply [ordinary Rothberger selection](omega-rothberger-implies-rothberger.md),
which [fails on the cylinder](fortissimo-cylinder-point.md).

On $F$ even a [single choice](fortissimo-power-cover-pairs.md)
suffices with those observations. On $I$ compactness gives a
[Markov rule for finite replies](markov-omega-selection.md).
Apply the [Markov summand theorem](target-games-markov-summand.md)
and [sum-product equivalence](target-games-sum-product.md).
In the other direction pull back covers along the projection onto
$F$. Each finite target on $F$ lifts to the slice at zero, so the
selected sets project to a winning reply. The
[Fortissimo obstruction](fortissimo-target-obstruction.md) forces
repeated access to an earlier cover. $\blacksquare$
