---
name: 'Metacompact strongly star-compact spaces are compact'
kind: implication
hypotheses: [metacompact, strongly-star-compact]
conclusion: compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.compact
---
## Statement

A [metacompact](../properties/metacompact.md),
[strongly star-compact](../properties/strongly-star-compact.md)
space is [compact](../properties/compact.md).

## Proof

Refine an arbitrary open cover by a point-finite open cover and apply
[the point multiplicity criterion](point-star-small-refinements.md)
to obtain a finite subcover. $\blacksquare$
