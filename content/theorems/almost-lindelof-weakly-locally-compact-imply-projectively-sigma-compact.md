---
name: Weakly locally compact almost Lindelöf spaces are projectively σ-compact
kind: implication
hypotheses: [almost-lindelof, weakly-locally-compact]
conclusion: projectively-sigma-compact
status: lean
lean: TopologyByExample.AlmostLindelofSpace.projectivelySigmaCompact_of_weaklyLocallyCompact
---
## Statement

Every [almost Lindelöf](../properties/almost-lindelof.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space
is [projectively σ-compact](../properties/projectively-sigma-compact.md).

## Proof

Every separable metrizable continuous image is
[Hausdorff](metrizable-implies-t2.md), so the
[Hausdorff image theorem](almost-lindelof-weakly-locally-compact-hausdorff-images.md)
makes it σ-compact. $\blacksquare$
