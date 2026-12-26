---
name: Every σ-compact space is projectively σ-compact
kind: implication
hypotheses: [sigma-compact]
conclusion: projectively-sigma-compact
status: lean
lean: TopologyByExample.ProjectivelySigmaCompact.of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space is [projectively σ-compact](../properties/projectively-sigma-compact.md).

## Proof

Write the domain as a countable union of compact sets. The images of
those sets are compact and cover the image. $\blacksquare$
