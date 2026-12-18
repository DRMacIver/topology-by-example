---
name: "A second circle in the absence of cut points"
kind: general
concerns: {properties: [connected, locally-path-connected, has-cut-point, t2], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.extra_circle
---
## Statement

Let $X$ be a connected locally path connected Hausdorff space without
a [cut point](../properties/has-cut-point.md). For each embedded
[circle](../spaces/circle/index.md) $C$ properly contained in $X$, there
is another embedded circle $D$ such that neither contains the other.

## Proof

The complement of $C$ is open since $C$ is compact. Choose a nonempty
open path component of that complement. It contains two distinct
points, since a singleton would be clopen in $X$. Join the points by
an arc $P$ inside the component.

Remove an interior point of $P$. The remaining space is connected
and locally path connected, so a second arc $Q$ joins the endpoints
without passing through the removed point. The two distinct arcs with
common endpoints [contain a circle](no-circle-unique-arcs.md) $D$
in their union. Since $P$ misses $C$, the intersection $C\cap D$ is
contained in $Q$. An arc cannot contain a circle, so neither circle
contains the other. $\blacksquare$
