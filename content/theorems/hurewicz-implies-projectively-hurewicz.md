---
name: Every Hurewicz space is projectively Hurewicz
kind: implication
hypotheses: [hurewicz]
conclusion: projectively-hurewicz
status: lean
lean: TopologyByExample.ProjectivelyHurewicz.of_hurewicz
---
## Statement

Every [Hurewicz](../properties/hurewicz.md) space is [projectively Hurewicz](../properties/projectively-hurewicz.md).

## Proof

The Hurewicz property [passes to continuous images](hurewicz-continuous-images.md),
in particular to separable metrizable images. $\blacksquare$
