---
name: No ray space contains an embedded circle
kind: general
concerns: {operators: [ray-resolution], spaces: [circle]}
status: lean
lean: TopologyByExample.RayResolution.not_isEmbedding_circle
---
## Statement

There is no topological embedding of the
[circle](../spaces/circle/index.md) in a
[ray space](../operators/ray-resolution.md).

## Proof

Suppose the image $S$ were a circle. It is compact and hence
[meets only countably many rays](ray-space-label-support.md).
As the circle is uncountable, some label $p$ occurs at least
twice in $S$. The [height on this ray, extended by zero on all
others](ray-space-height-coordinate.md), is continuous on $S$
because $S$ is Hausdorff.

Choose a level strictly between the two distinct positive heights.
Connectedness gives a point at this level. There is only one
such point, since the positive value specifies both the label and
the height. Removing this point disconnects $S$ into the nonempty
parts above and below the level, whereas a circle with one point
removed is connected. $\blacksquare$
