---
name: 'Strongly paracompact star-compact spaces are compact'
kind: implication
hypotheses: [strongly-paracompact, star-compact]
conclusion: compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.compact
---
## Statement

A [strongly paracompact](../properties/strongly-paracompact.md),
[star-compact](../properties/star-compact.md) space is
[compact](../properties/compact.md).

## Proof

Every open cover admits a star-finite open refinement covering the
space, so it [has a finite subcover](family-star-finite-refinements.md). $\blacksquare$
