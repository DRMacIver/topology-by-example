---
name: 'Separated closed classes give compact point closures in spaces with the fixed-point property'
kind: implication
hypotheses: [countable-closed-point-separation, fixed-point-property]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_fixed
---
## Statement

Let $X$ be a space with the [fixed-point property](../properties/fixed-point-property.md).
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

By the [closed specialisation theorem for the fixed-point property](fixed-point-property-closed-specialization.md),
every point specialises to a closed point.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
