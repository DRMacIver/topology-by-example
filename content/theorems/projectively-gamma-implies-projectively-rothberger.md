---
name: Every projectively γ space is projectively Rothberger
kind: implication
hypotheses: [projectively-gamma]
conclusion: projectively-rothberger
status: lean
lean: TopologyByExample.ProjectivelyGamma.rothberger
---
## Statement

Every [projectively γ](../properties/projectively-gamma.md) space is [projectively Rothberger](../properties/projectively-rothberger.md).

## Proof

Each separable metrizable image has the γ property and therefore
is [$\omega$-Rothberger](gamma-space-implies-omega-rothberger.md).
It follows that it is [Rothberger](omega-rothberger-implies-rothberger.md). $\blacksquare$
