---
name: P-spaces are basically disconnected
kind: implication
hypotheses: [p-space]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.pSpace_basicallyDisconnected
---
## Statement

Every [P-space](../properties/p-space.md) is [basically disconnected](../properties/basically-disconnected.md).

## Proof

Every zero set is a $G_\delta$, since $\{0\}$ is a $G_\delta$ in $\mathbb{R}$
and continuous inverse images preserve countable intersections of open sets.
Thus every zero set is open as well as closed. Its complement is clopen,
so it equals its open closure. $\blacksquare$
