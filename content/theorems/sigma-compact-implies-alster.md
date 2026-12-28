---
name: σ-compact spaces are Alster
kind: implication
hypotheses: [sigma-compact]
conclusion: alster
status: lean
lean: TopologyByExample.Alster.of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space is [Alster](../properties/alster.md).

## Proof

Write the space as a countable union of compact subsets. For each one
choose finitely many members of the given family covering it. These
choices together form a countable subcover. $\blacksquare$
