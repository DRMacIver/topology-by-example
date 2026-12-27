---
name: 'Compact spaces are strongly star-compact'
kind: implication
hypotheses: [compact]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_compact
---
## Statement

Every [compact](../properties/compact.md) space
is [strongly star-compact](../properties/strongly-star-compact.md).

## Proof

Discard any empty sets from a finite subcover and choose a point in
each remaining set. Their star contains every member of this subcover. $\blacksquare$
