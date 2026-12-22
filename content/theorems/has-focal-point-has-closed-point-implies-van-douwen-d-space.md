---
name: 'A focal point and a closed point imply the D-space property'
kind: implication
hypotheses: [has-focal-point, has-closed-point]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_focal_closed
---
## Statement

A space having both a [focal point](../properties/has-focal-point.md)
and a [closed point](../properties/has-closed-point.md) is a
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Let $p$ be focal and $q$ closed. Every point specialises to $p$,
so $p\in\overline{\{q\}}=\{q\}$. Hence $\{p\}$ is closed discrete.
For every neighbourhood assignment the open set assigned to $p$ is the
whole space, so this singleton suffices. $\blacksquare$
