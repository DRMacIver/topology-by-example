---
name: Projection onto the sphere
status: lean
lean: TopologyByExample.FilippovSphere.continuous_projection
---
## Statement

The projection $P:X\to S^2$ is continuous.

## Proof

Composing $P$ with the [quotient map](collapse.md) $q$ gives the disk projection $\pi$ followed by the map from the closed disk to $S^2$ that agrees with $j$ on $D$ and sends the boundary to the pole. This last map is continuous since the complement of an open neighbourhood of the pole pulls back to a compact subset of $D$. Thus $P\circ q$ is continuous, which suffices by the quotient property. $\blacksquare$
