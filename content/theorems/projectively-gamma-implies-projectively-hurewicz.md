---
name: Every projectively γ space is projectively Hurewicz
kind: implication
hypotheses: [projectively-gamma]
conclusion: projectively-hurewicz
status: lean
lean: TopologyByExample.ProjectivelyGamma.hurewicz
---
## Statement

Every [projectively γ](../properties/projectively-gamma.md) space is [projectively Hurewicz](../properties/projectively-hurewicz.md).

## Proof

In each separable metrizable image the γ property gives the
[$\omega$-Hurewicz property](gamma-space-implies-omega-hurewicz.md),
which [implies the Hurewicz property](omega-hurewicz-implies-hurewicz.md). $\blacksquare$
