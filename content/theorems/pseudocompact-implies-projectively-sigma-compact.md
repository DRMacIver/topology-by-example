---
name: Pseudocompact spaces are projectively σ-compact
kind: implication
hypotheses: [pseudocompact]
conclusion: projectively-sigma-compact
status: lean
lean: TopologyByExample.ProjectivelySigmaCompact.of_pseudocompact
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md) space is [projectively σ-compact](../properties/projectively-sigma-compact.md).

## Proof

A continuous image of a pseudocompact space is pseudocompact, since
a continuous real function on the image pulls back to one on the
domain with the same range. A metrizable image is completely regular
and [paracompact](metrizable-implies-paracompact.md), hence metacompact.
It is therefore [compact](completely-regular-pseudocompact-metacompact-implies-compact.md),
which gives σ-compactness. $\blacksquare$
