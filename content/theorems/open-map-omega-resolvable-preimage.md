---
name: "ω-resolvability pulls back along open maps"
kind: general
concerns: {properties: [omega-resolvable]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_isOpenMap
---
## Statement

If $f:X\to Y$ is an open map and $Y$ is [ω-resolvable](../properties/omega-resolvable.md),
then $X$ is ω-resolvable.

## Proof

The inverse images of disjoint dense sets are disjoint. They
are dense because the image of each nonempty open set is
nonempty and open. $\blacksquare$
