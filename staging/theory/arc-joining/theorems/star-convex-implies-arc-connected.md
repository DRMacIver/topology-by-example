---
name: Star-convex sets are arc connected
kind: general
concerns: {properties: [arc-connected, t2]}
status: lean
lean: TopologyByExample.arcConnectedSpace_of_starConvex
---
## Statement

A star-convex subset of a Hausdorff real topological vector space is
[arc connected](../properties/arc-connected.md).

## Proof

A star centre lies on a straight segment to each point of the set, with the
whole segment contained in the set. Between distinct endpoints this segment
is an arc under its linear parametrization. Any two distinct points can
therefore be [joined by an arc](joining-arcs-in-hausdorff-spaces.md) through
the union of their two segments to the centre. $\blacksquare$
