---
name: 'Countable metacompactness and strong star-compactness give countable compactness'
kind: implication
hypotheses: [countably-metacompact, strongly-star-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.countablyCompact_of_countablyMetacompact
---
## Statement

A [countably metacompact](../properties/countably-metacompact.md),
[strongly star-compact](../properties/strongly-star-compact.md) space
is [countably compact](../properties/countably-compact.md).

## Proof

Each countable open cover has a point-finite open refinement covering
the space. Hence it [admits a finite subcover](point-star-small-refinements.md). $\blacksquare$
