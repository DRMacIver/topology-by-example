---
name: 'A $T_D$ nodec space is $T_{1/2}$'
kind: implication
hypotheses: [t-d, nodec]
conclusion: t-half
status: lean
lean: TopologyByExample.NodecSpace.tHalf
---
## Statement

A [$T_D$](../properties/t-d.md) [nodec](../properties/nodec.md) space
satisfies [$T_{1/2}$](../properties/t-half.md).

## Proof

A singleton which is not open is a discrete set of nonisolated points.
Such a set is [closed](nodec-td-discrete-closed.md). $\blacksquare$
