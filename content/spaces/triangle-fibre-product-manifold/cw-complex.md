---
value: true
status: lean
lean: TopologyByExample.TriangleGroups.PairedPlanes.cw
---
Identify each closed triangle with the simplex of nonnegative
coordinates of sum one, by rescaling each ray to the unit sheet.
Indeed, the entries of $B$ are positive, so the rescaling factor
$B(x,x)^{-1/2}$ is defined and positive. The inverse divides by
the coordinate sum.

Triangulate the product of the two simplices by the
[order complex of the product](../../theorems/order-complex-product.md)
of two three-element chains. On every open simplex the joint
support is fixed, so both marginal supports are fixed. Thus in
each factor the set of walls containing the point is constant on
the open simplex.

By the [finite index argument](compact.md), finitely
many translated copies map onto $M$ together. Suppose points from
two such copies have the same image. A pair of words takes one
point of the original closed chamber product to the other. The
[tiling theorem](../../theorems/triangle-group-tiling.md) says
the points are equal, and each word belongs to the group generated
by the walls through the corresponding point. These walls contain
the whole open simplex, so the two copies agree throughout that
simplex. The quotient is [Hausdorff](topological-manifold.md), and
[gluing along cells](../../theorems/cw-gluing-along-cells.md) gives
the CW structure. $\blacksquare$
