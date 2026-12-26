---
name: 'Crowded Hausdorff nodec spaces are anticompact'
kind: implication
hypotheses: [t2, nodec, ~has-isolated-point]
conclusion: anticompact
status: lean
lean: TopologyByExample.NodecSpace.anticompact
---
## Statement

A [Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space
without [isolated points](../properties/has-isolated-point.md) is
[anticompact](../properties/anticompact.md).

## Proof

A compact set contains
[only finitely many nonisolated points](nodec-hausdorff-compact-nonisolated.md),
which here exhaust the set. $\blacksquare$
