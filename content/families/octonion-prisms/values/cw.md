---
property: cw-complex
value: true
status: lean
lean: TopologyByExample.OctonionPrisms.cw
lean_proof: "TopologyByExample.OctonionPrisms.cw circle o hf"
---
The [eight cells of $G_2$](../../../spaces/octonion-automorphism-group/cw-complex.md)
and the usual cell structures of the
[circle](../../../spaces/circle/cw-complex.md) and interval give
[product CW structures](../../../theorems/product-cw-complex-locally-compact.md)
on $G$, $Y$ and $P$. All the factors are compact.

Use the chosen CW structure on $Y$ and its product with the interval
to make $(x,0)$ and $(y,1)$ vertices. For a single cylinder, use the
chosen structure on $P$ instead. In each case there are
[only finitely many cells by compactness](../../../theorems/cw-compact-homogeneous-implies-manifold.md).
An attachment identifies two vertices, one on the prism and the
other on an arc or on the
[finite CW-complex forming the cylinder](../../../spaces/oscillating-cylinder/cw-complex.md).
The gluing relation is closed on the compact Hausdorff disjoint union,
so its quotient is Hausdorff.
Keep all the positive-dimensional cells, composing their characteristic
maps with the quotient map. The weak topology agrees with the quotient
topology since closedness can be tested separately on the pieces. $\blacksquare$
