---
property: aspherical
value: true
status: lean
lean: TopologyByExample.CWSquarePrisms.asph
lean_proof: "TopologyByExample.CWSquarePrisms.asph a o"
---
We first show that $|T|$ is aspherical. Use the
[ordinary double mapping cylinder of the same homotopy type](../../torsion-prisms/index.md).
Write $P=B_2\times B_2$ and $L=B_2$. Two cylinders on $B_2$ join
$P$ to $L$, attached by the two axes at $P$ and by the identity at
$L$. Write $\lambda_0(x)=(x,b)$ and $\lambda_1(x)=(b,x)$ for the axes.
Both targets and the two cylinder sections are aspherical by
[asphericity of $B_2$](../../perfect-prisms/values/asph.md) and
[the product theorem](../../../theorems/product-aspherical.md).

*Injectivity on fundamental groups.* Take copies $P_s,L_s$ indexed by
$s\in\mathbb Z/2$. Join $P_s$ to $L_{s+j}$ by a copy of cylinder $j$
for $j=0,1$. Forgetting the indices gives a double cover. Indeed a
target with short adjacent collars lifts to two disjoint copies, and
the open cylinder interiors do too.

Map this cover to $P$ by the identity on $P_0$, coordinate exchange
on $P_1$ and $\lambda_s$ on $L_s$. The two ends of each cylinder
give the same map $\lambda_{s+j}$, so extend constantly along its
intervals. The resulting map retracts onto $P_0$. Its first coordinate
retracts onto $L_0$, identifying that copy with $B_2$. Thus both targets
inject on fundamental groups in the cover and hence in the original
space. Each cylinder section also injects, since it is homotopic into
$L$ by the identity.

*The universal cover.* Split the double cylinder at the middle sections
and lift this decomposition to the universal cover. By the injections,
each component above a half or a middle section is its universal cover.
All these components are contractible by asphericity and Whitehead's
theorem. Mayer–Vietoris gives zero homology in degrees at least two
for the universal cover. It is simply connected, so its first homology
also vanishes. Hurewicz rules out a first nonzero higher homotopy group.
This proves asphericity of $|T|$.

*The final gluing.* The [circle section](../index.md) has a left inverse.
The map $|i|$ represents
[one of the four generators, of infinite order](../../../spaces/higman-four-block-complex/abelian-fundamental-group.md)
of the fundamental group of the
[aspherical Higman complex](../../../spaces/higman-four-block-complex/aspherical.md).
Hence both maps induce injections. The
[tree of universal covers argument](../../torsion-prisms/values/asph.md)
for a connected common circle gives asphericity of $Q$. The same
argument proves that [$K$ and $D$ are aspherical](../../torsion-prisms/values/asph.md).
Apply the product theorem when needed and then the
[deformation retraction to $Y$](../index.md). $\blacksquare$
