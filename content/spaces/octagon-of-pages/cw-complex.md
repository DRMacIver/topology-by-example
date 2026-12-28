---
value: true
status: lean
lean: TopologyByExample.CWOctagon.Octagon.cw
---
Use the given graph edges and subdivide every circle at $0$ and
$1/2$. In each double mapping cylinder keep the cells at both
ends and take $(0,1)\times e$ for every open cell $e$ of the
attaching space. Use products of the cells for each product.

The graph circuits, power maps and $\tau$ take vertices to
vertices and preserve or lower cell dimension. For $a_b$ a radial
interval through a circle vertex travels along a radial interval
and a core circle, hence stays in the one-dimensional skeleton.
The other annular cells have dimension two, the maximum dimension
in $K_b$. The inclusions $s_j$ preserve dimensions. Thus the two
ends of every added cylinder cell map to cells of strictly smaller
dimension. This also holds for its lateral boundary by induction.

All the quotients are Hausdorff. In each cylinder construction the
equivalence relation on the compact Hausdorff disjoint union is
closed, being the diagonal together with the endpoint graphs,
their transposes and the pairs of endpoints with equal attaching
image. The characteristic disks are products of disks and intervals,
homeomorphic to disks by radial rescaling. They cover the quotient
and are injective on their interiors, which meet no boundary point
of the same disk. Their interior restrictions are embeddings since
the disks are compact and the quotient is Hausdorff. Closedness can
be tested on these finitely many closed images. This gives the
[CW structure](../../properties/cw-complex.md). $\blacksquare$
