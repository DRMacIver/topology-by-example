---
name: Closed projection with a Lindelöf factor
kind: general
concerns: {properties: [lindelof, p-space]}
status: lean
lean: TopologyByExample.PSpace.closedMap_snd
---
## Statement

If $X$ is [Lindelöf](../properties/lindelof.md) and $Y$ is a [P-space](../properties/p-space.md),
then the projection $X\times Y\to Y$ is closed.

## Proof

For a closed set $F$ and a point $y$ outside its projection,
cover $X\times\{y\}$ by open rectangles disjoint from $F$
whose second sides contain $y$. Countably many of their first
sides cover $X$. The intersection of the corresponding second
sides is an open neighbourhood of $y$ missing the projection. $\blacksquare$
