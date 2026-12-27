---
name: 'Every $T_0$ nodec space is a $d$-space'
kind: implication
hypotheses: [t0, nodec]
conclusion: d-space
status: lean
lean: TopologyByExample.NodecSpace.dSpace
---
## Statement

Every [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space is a [$d$-space](../properties/d-space.md).

## Proof

Each nonempty directed set has a
[greatest element](nodec-directed-greatest.md), which is its least
upper bound and belongs to its closure. $\blacksquare$
