---
name: The union of two intersecting arc connected subspaces of a Hausdorff space is arc connected
kind: general
concerns: {properties: [arc-connected, t2]}
status: lean
lean: TopologyByExample.arcConnectedSpace_union
---
## Statement

If two [arc connected](../properties/arc-connected.md) subspaces of a
[Hausdorff space](../properties/t2.md) intersect, their union is arc connected.

## Proof

Choose a point in the intersection. Every other point of the union can
be joined to it by an arc in one of the subspaces. The union is itself
Hausdorff, so [joining these arcs](joining-arcs-in-hausdorff-spaces.md)
gives an arc in the union between any two distinct points. $\blacksquare$
