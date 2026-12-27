---
name: 'Crowded nodec spaces with unique sequential limits are anticompact'
kind: implication
hypotheses: [unique-sequential-limits, nodec, ~has-isolated-point]
conclusion: anticompact
status: lean
lean: TopologyByExample.NodecSpace.anticompact_of_unique
---
## Statement

A [nodec](../properties/nodec.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and no [isolated points](../properties/has-isolated-point.md) is
[anticompact](../properties/anticompact.md).

## Proof

All points of any compact set are nonisolated in the ambient space,
so the set is [finite](nodec-unique-sequential-limits-compact-nonisolated.md). $\blacksquare$
