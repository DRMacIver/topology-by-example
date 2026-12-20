---
name: Basic disconnectedness in compactly generated F-spaces omitting $\beta\mathbb N$
kind: implication
hypotheses: [f-space, k2-space, ~contains-beta-nat]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FSpace.basicallyDisconnected_of_kTwo
---
## Statement

Let $X$ be a [compactly generated](../properties/k2-space.md)
[F-space](../properties/f-space.md) containing
[no copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).
Then $X$ is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Under these hypotheses, [every cozero set is closed](f-space-k2-closed-cozeros.md).
Its closure is the cozero set itself and hence is open. $\blacksquare$
