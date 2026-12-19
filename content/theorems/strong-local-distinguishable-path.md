---
name: One path between distinguishable points forces local path connectedness
kind: general
concerns: {properties: [strongly-locally-homogeneous, homogeneous, locally-path-connected, totally-path-disconnected]}
status: lean
lean: TopologyByExample.StrongLocalPaths.of_distinguishable
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
Suppose some path in $X$ joins two topologically distinguishable points,
meaning that some open set contains exactly one of them. Then $X$ is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Homogeneity transports the given path to one from any prescribed point
$x$ to a point distinguishable from $x$. Thus the path component of
$x$ in $X$ contains a point distinguishable from $x$. By the
[path component criterion](strong-local-path-component.md), the path
component of $x$ in every open neighbourhood is itself a neighbourhood
of $x$. Applying this at every point makes each path component of
every open set open, giving local path connectedness. $\blacksquare$
