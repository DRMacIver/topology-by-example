---
name: A simple closed curve in the absence of cut points
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.contains_circle_of_no_cutPoint
---
## Statement

Every nondegenerate connected locally path connected Hausdorff space without
a [cut point](../properties/has-cut-point.md) contains a
[simple closed curve](no-circle-unique-arcs.md).

## Proof

Join distinct points $a,b$ by an arc, and choose a point $p$ on the arc
other than its endpoints. The complement of $p$ is
connected and locally path connected, so it contains a second arc joining
$a$ to $b$. The two arcs have different images, which
[forces a simple closed curve](no-circle-unique-arcs.md). $\blacksquare$
