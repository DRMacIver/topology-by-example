---
name: Asphericity for pseudonormal spaces with the fixed point property with a countable dispersion set
kind: implication
hypotheses: [fixed-point-property, pseudonormal, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.CompactCurveTests.PseudoDispersion.aspherical_fixed
---
## Statement

Let $X$ be a space with the [fixed point property](../properties/fixed-point-property.md).
Suppose $X$ is [pseudonormal](../properties/pseudonormal.md)
and admits a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

The fixed point property gives every point a
[closed specialisation](fixed-point-property-closed-specialization.md).
Apply the [compact support criterion for asphericity](compact-curves-aspherical.md). $\blacksquare$
