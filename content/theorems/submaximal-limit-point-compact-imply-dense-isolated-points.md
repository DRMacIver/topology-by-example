---
name: 'Limit point compact submaximal spaces have dense isolated points'
kind: implication
hypotheses: [submaximal, limit-point-compact]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_limitPointCompact
---
## Statement

A [submaximal](../properties/submaximal.md)
[limit point compact](../properties/limit-point-compact.md) space has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

As in the [compact set argument](submaximal-compact-nonisolated.md),
an infinite set of nonisolated points would contain an infinite closed
discrete subset. This contradicts limit point compactness. The finitely
many nonisolated points are closed by $T_{1/2}$. If any nonempty open
set consisted entirely of such points, deleting all but one would
produce an isolated point. $\blacksquare$
