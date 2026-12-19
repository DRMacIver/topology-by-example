---
property: aspherical
value: true
status: lean
lean: TopologyByExample.CWPerfect.asph
lean_proof: "TopologyByExample.CWPerfect.asph odd torsion o hf"
---
The [Higman complex](../../../spaces/higman-four-block-complex/aspherical.md)
is aspherical. The circle map $|i|$ induces an injection on fundamental
groups since it represents an
[infinite-order generator](../../../spaces/higman-four-block-complex/abelian-fundamental-group.md).

*The double cylinder.* The two halves of $B_2$ deformation retract
onto their copies of $|H|$. The inclusions of the common circle followed
by these retractions are $|i|$ and $|i|\circ |a|$. They are both
injective on fundamental groups.

*The two strips.* Sending $u\in A$ to $(i(u),i(a(u)))$ and fixing
$H\times H$ decreases each element of $Z$ weakly. This gives a deformation
retraction of $|Z|$ to $|H|\times |H|$ by the
[order homotopy for mapping cylinders](../../torsion-prisms/index.md).
Projection to the first factor restricts on the circle to $|i|$, so
$|A|\to |Z|$ induces an injection on fundamental groups. Every chain in
the defining order of $B_3$ belongs to a strip containing its least
element, since $A$ is an upper set in $Z$. Thus the two subcomplexes
$|A|\times|Z|$ and $|Z|\times|A|$ cover $B_3$ and meet in
$|A|\times|A|$. Here products of orders give the
[chain triangulation of a product](../../torsion-prisms/index.md).
Both inclusions of the common torus induce injections by the
[product formula for fundamental groups](../../../theorems/product-abelian-fundamental-group.md).

*The gluings.* In each case the two subcomplexes and their intersection
are aspherical, using [asphericity of products](../../../theorems/product-aspherical.md).
The [tree of universal covers argument](../../torsion-prisms/values/asph.md)
now applies. The intersection is a subcomplex on both sides, so inserting
a cylinder on it preserves the homotopy type. The injections give a tree
of contractible vertex and edge spaces in the universal cover. A finite
subtree gives a contractible union by removing leaves, and every sphere
map lands over a finite subtree by compactness. This proves asphericity of
$B_2$ and $B_3$. The same argument gives
[asphericity of $D$](../../torsion-prisms/values/asph.md). Taking the
product when required and using the [retraction](../index.md) finishes
the proof. $\blacksquare$
