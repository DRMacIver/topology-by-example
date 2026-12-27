---
name: Spaces below the pseudointersection number are projectively γ
kind: general
concerns: {properties: [projectively-gamma]}
status: lean
lean: TopologyByExample.ProjectivelyGamma.of_small
---
## Statement

If $X$ has cardinality less than the [pseudointersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$, it is [projectively γ](../properties/projectively-gamma.md).

## Proof

Every separable metrizable continuous image has second countable
finite powers and is thus [ω-Lindelöf](omega-lindelof-finite-powers.md).
Since its size is below $\mathfrak p$, it has
[the γ property](omega-lindelof-below-pseudo-intersection-implies-gamma-space.md). $\blacksquare$
