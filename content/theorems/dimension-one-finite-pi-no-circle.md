---
name: "Finite fundamental groups exclude circles in dimension one"
kind: general
concerns: {properties: [t2, normal, dim-at-most-one, finite-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.no_circle_of_finite_pi
---
## Statement

If all fundamental groups of a normal Hausdorff space of
[dimension at most one](../properties/dim-at-most-one.md) are finite,
the space contains no embedded circle.

## Proof

Every embedded circle is a retract by
[circle extension](circle-extension-dimension-one.md). At a point
of this circle the map induced by its inclusion would embed
$\mathbb Z$ into a finite group. $\blacksquare$
