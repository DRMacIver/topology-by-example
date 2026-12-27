---
name: 'Countably compact spaces are strongly star-compact'
kind: implication
hypotheses: [countably-compact]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space
is [strongly star-compact](../properties/strongly-star-compact.md).

## Proof

For an open cover choose [a set with full star](separated-star-selection.md)
meeting each cover member in at most one point. If the set were
infinite, take a sequence of distinct points in it. Countable
compactness gives a cluster point of the sequence. A cover member
through that point must contain infinitely many terms, a contradiction. $\blacksquare$
