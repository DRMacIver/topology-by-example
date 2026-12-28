---
name: Closed cozero sets in basically disconnected almost P-spaces
kind: general
concerns:
  properties: [basically-disconnected, almost-p-space]
status: lean
lean: TopologyByExample.AlmostPSpace.isClosed_cozero
---
## Statement

In a [basically disconnected](../properties/basically-disconnected.md)
[almost P-space](../properties/almost-p-space.md) every cozero set is closed.

## Proof

For a cozero set $U$, its closure is open and $X\setminus U$ is a
zero set, hence a $G_\delta$. Thus $\overline U\setminus U$ is a
$G_\delta$ with empty interior. It must be empty. $\blacksquare$
