---
name: 'Separated closed classes give compact point closures in countably metacompact spaces with countable dispersion'
kind: implication
hypotheses: [countable-closed-point-separation, countably-metacompact, has-countable-dispersion-set]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_dispersion
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

The [minimal class theorem for countable dispersion](dispersion-minimal-closed-classes.md)
gives a countable closed class of indistinguishable points in every point closure.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
