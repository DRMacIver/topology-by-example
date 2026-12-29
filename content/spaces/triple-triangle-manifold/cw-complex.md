---
value: true
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.cw
---
Identify each triangle with a standard simplex by normalising
the coordinate sum as in the
[two-plane construction](../triangle-fibre-product-manifold/cw-complex.md).
Triangulate the product using the
[order complex](../../theorems/order-complex-product.md) of
the product of three three-element chains. The support in
each factor is constant on each open simplex.

Take finitely many [translated copies](compact.md) whose
images cover $E$. If two points from these copies have the
same image, a triple of words takes one point in the original
product of triangles to another. In each factor the
[tiling theorem](../../theorems/triangle-group-tiling.md)
forces the two points to agree, and the corresponding word
fixes the face containing the point in its relative interior.
Thus the two copies agree on the entire open simplex.
The quotient is [Hausdorff](topological-manifold.md), so
[gluing along cells](../../theorems/cw-gluing-along-cells.md)
gives a finite CW structure. $\blacksquare$
