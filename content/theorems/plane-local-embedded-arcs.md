---
name: Local embedded arcs in a product with the plane
kind: general
concerns: {properties: [locally-embedded-arc-connected, locally-path-connected, t1]}
status: lean
lean: TopologyByExample.EmbeddedArcs.local_plane
---
## Statement

If $X$ is [locally path connected](../properties/locally-path-connected.md)
and [$T_1$](../properties/t1.md), then $X\times\mathbb R^2$ is
[locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md).

## Proof

A base is given by products of path-connected open sets in $X$
with bounded open rectangles in the plane. Each such rectangle
is homeomorphic to the plane, so the
[product theorem](plane-embedded-arcs.md) applies to every basic
open set. $\blacksquare$
