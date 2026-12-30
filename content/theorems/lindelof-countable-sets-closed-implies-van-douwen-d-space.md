---
name: A Lindelöf weak P-space is a D-space
kind: implication
hypotheses: [lindelof, countable-sets-closed]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.CountableSetsClosed.vanDouwen
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space in which
[countable sets are closed](../properties/countable-sets-closed.md)
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Given an assignment $x\mapsto U_x$ of open neighbourhoods, choose
a countable set $D$ of points whose assigned neighbourhoods cover
the space. Then $D$ is closed. For each $x\in D$, the set $D\setminus\{x\}$
is also closed, so its complement isolates $x$ in $D$. $\blacksquare$
