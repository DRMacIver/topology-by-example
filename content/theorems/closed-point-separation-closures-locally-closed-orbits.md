---
name: 'Separated closed classes give compact point closures in $T_D$ monotone convergence spaces with finitely many orbits'
kind: implication
hypotheses: [countable-closed-point-separation, finitely-many-orbits, d-space, t-d]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_locallyClosed
---
## Statement

Let $X$ be a [$T_D$](../properties/t-d.md)
[monotone convergence space](../properties/d-space.md) with
[finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

The [orbit argument for locally closed points](locally-closed-orbit-minima.md)
gives a closed specialisation of every point.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
