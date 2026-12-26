---
name: The γ property implies the projective γ property
kind: implication
hypotheses: [gamma-space]
conclusion: projectively-gamma
status: lean
lean: TopologyByExample.ProjectivelyGamma.of_gamma
---
## Statement

Every [γ](../properties/gamma-space.md) space is [projectively γ](../properties/projectively-gamma.md).

## Proof

The γ property [passes to continuous images](gamma-space-continuous-images.md).
Apply this to the separable metrizable images. $\blacksquare$
