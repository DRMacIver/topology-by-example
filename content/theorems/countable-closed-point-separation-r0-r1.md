---
name: 'Countable separation at closed points of the quotient implies R₁ in R₀ spaces'
kind: implication
hypotheses: [countable-closed-point-separation, r0]
conclusion: r1
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.preregular
---
## Statement

If an [$R_0$](../properties/r0.md) space has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md),
then it is [$R_1$](../properties/r1.md).

## Proof

The [quotient is $T_1$](kolmogorov-quotient-r0.md).
Given two distinct points, apply the separation hypothesis to the
first point and the singleton consisting of the second. Thus the
quotient is Hausdorff, [as required](kolmogorov-quotient-r1.md). $\blacksquare$
