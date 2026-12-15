---
name: 'An ultraconnected space with a closed point has a focal point'
kind: implication
hypotheses: [ultraconnected, has-closed-point]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.focalPoint_of_closedPoint_ultraconnected
---
## Statement

An [ultraconnected](../properties/ultraconnected.md) space with a
[closed point](../properties/has-closed-point.md) has a
[focal point](../properties/has-focal-point.md).

## Proof

Let $p$ be closed. The closure of every singleton meets
$\overline{\{p\}}=\{p\}$, so every point specialises to $p$. $\blacksquare$
