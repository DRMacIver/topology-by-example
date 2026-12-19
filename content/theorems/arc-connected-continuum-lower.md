---
name: "A nondegenerate arc-connected space has at least continuum many points"
kind: general
concerns:
  properties: [arc-connected, nondegenerate, cardinality-less-than-c]
status: lean
lean: TopologyByExample.ArcConnectedSpace.continuum_le
---
## Statement

If $X$ is [arc-connected](../properties/arc-connected.md) and has at
least two points, then $|X|\ge\mathfrak c$.

## Proof

An arc between two distinct points embeds the unit interval in $X$.
Its image already has cardinality $\mathfrak c$. $\blacksquare$
