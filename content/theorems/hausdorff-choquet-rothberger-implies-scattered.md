---
name: Hausdorff strongly Choquet Rothberger spaces are scattered
kind: implication
hypotheses: [t2, strongly-choquet, rothberger]
conclusion: scattered
status: lean
lean: TopologyByExample.StronglyChoquetSpace.scattered_of_rothberger
---
## Statement

A [Hausdorff](../properties/t2.md) [strongly Choquet](../properties/strongly-choquet.md)
[Rothberger](../properties/rothberger.md) space is
[scattered](../properties/scattered.md).

## Proof

The [Kolmogorov quotient is scattered](choquet-rothberger-scattered-quotient.md)
since Hausdorff spaces are R₁. Distinct points have different open
neighbourhoods, so the quotient map is a homeomorphism. $\blacksquare$
