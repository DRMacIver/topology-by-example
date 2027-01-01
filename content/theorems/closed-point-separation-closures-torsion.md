---
name: 'Separated closed classes give compact point closures in spaces with finitely many orbits and periodic homeomorphisms'
kind: implication
hypotheses: [countable-closed-point-separation, finitely-many-orbits, torsion-homeomorphism-group]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_orbits
---
## Statement

Let $X$ be a space with [finitely many orbits](../properties/finitely-many-orbits.md)
and a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

By the [minimal specialisation theorem for periodic homeomorphisms](torsion-finite-orbits-minimal-specialisation.md),
every point closure contains a closed class of indistinguishable points.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
