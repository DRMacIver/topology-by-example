---
name: 'A crowded $T_{1/2}$ space is $T_1$'
kind: implication
hypotheses: [t-half, ~has-isolated-point]
conclusion: t1
status: lean
lean: TopologyByExample.THalfSpace.t1
---
## Statement

A [$T_{1/2}$](../properties/t-half.md) space with no
[isolated points](../properties/has-isolated-point.md) is
[$T_1$](../properties/t1.md).

## Proof

No singleton is open, so each must be closed. $\blacksquare$
