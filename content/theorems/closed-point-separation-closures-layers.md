---
name: 'Separated closed classes give compact point closures in countably metacompact spaces of countable dimension'
kind: implication
hypotheses: [countable-closed-point-separation, countably-metacompact, countable-dimensional]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_layers
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[countable-dimensional](../properties/countable-dimensional.md) space.
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

The [countable-dimensional case of the closed class theorem](countably-metacompact-closed-classes.md)
gives a closed class of indistinguishable points in every point closure.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
