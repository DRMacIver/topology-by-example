---
name: 'Separated closed classes give compact point closures in countably metacompact spaces without convergent injections'
kind: implication
hypotheses: [countable-closed-point-separation, countably-metacompact, '~has-nontrivial-convergent-sequence']
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_of_noSequence
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
without a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
If $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it has [compact point closures](../properties/compact-point-closures.md).

## Proof

By the [closed class theorem in the absence of convergent injections](countably-metacompact-closed-classes.md),
every point closure contains a closed class of indistinguishable points.
The [criterion using separated closed classes](separated-closed-classes-compact-point-closures.md)
now gives compact point closures. $\blacksquare$
