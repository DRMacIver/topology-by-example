---
name: 'Resolvability pulls back along open maps'
kind: general
concerns:
  properties: [resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.of_isOpenMap
---
## Statement

If $f:X\to Y$ is an open map and $Y$ is
[resolvable](../properties/resolvable.md), then $X$ is resolvable.

## Proof

Take the preimages of two disjoint dense subsets. The image of each
nonempty open subset of $X$ is nonempty and open, so it meets both
dense sets. $\blacksquare$
