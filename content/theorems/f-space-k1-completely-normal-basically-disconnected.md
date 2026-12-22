---
name: Basic disconnectedness in $k_1$ F-spaces under complete normality
kind: implication
hypotheses: [f-space, k1-space, completely-normal]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_kOne_completelyNormal
---
## Statement

Let $X$ be an [F-space](../properties/f-space.md) and a
[$k_1$-space](../properties/k1-space.md) [that is completely normal](../properties/completely-normal.md).
Then $X$ is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Under these hypotheses, [every cozero set is closed](f-space-k1-closed-cozeros.md).
Its closure is the cozero set itself and hence is open. $\blacksquare$
