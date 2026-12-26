---
name: 'Crowded submaximal spaces are anticompact'
kind: implication
hypotheses: [submaximal, ~has-isolated-point]
conclusion: anticompact
status: lean
lean: TopologyByExample.SubmaximalSpace.anticompact
---
## Statement

A [submaximal](../properties/submaximal.md) space without
[isolated points](../properties/has-isolated-point.md) is
[anticompact](../properties/anticompact.md).

## Proof

Every compact subset consists of nonisolated points, so it is
[finite](submaximal-compact-nonisolated.md). $\blacksquare$
