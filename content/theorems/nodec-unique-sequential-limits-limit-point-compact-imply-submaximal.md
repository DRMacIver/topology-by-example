---
name: 'Limit point compact nodec spaces with unique sequential limits are submaximal'
kind: implication
hypotheses: [unique-sequential-limits, nodec, limit-point-compact]
conclusion: submaximal
status: lean
lean: TopologyByExample.NodecSpace.submaximal_of_limitPointCompact_unique
---
## Statement

A [limit point compact](../properties/limit-point-compact.md)
[nodec](../properties/nodec.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [submaximal](../properties/submaximal.md).

## Proof

The complement of a dense set consists entirely of nonisolated points.
If it were infinite it would contain an
[infinite discrete set](unique-sequential-limits-infinite-discrete-subset.md),
[closed](nodec-td-discrete-closed.md) since the space is
[$T_1$](unique-sequential-limits-implies-t1.md) and hence $T_D$.
This contradicts limit point compactness. Thus the complement is finite
and hence closed, proving that every dense set is open. $\blacksquare$
