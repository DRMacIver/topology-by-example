---
name: Dense isolated points in strongly star-compact submaximal spaces
kind: implication
hypotheses: [submaximal, strongly-star-compact]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_stronglyStarCompact
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md)
[submaximal](../properties/submaximal.md) space has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

A nonempty open set containing no isolated points would contain a
nonempty open set [covered by finitely many nowhere dense sets](submaximal-strong-star-nowhere-dense-cover.md).
But a finite union of nowhere dense sets is nowhere dense.
$\blacksquare$
