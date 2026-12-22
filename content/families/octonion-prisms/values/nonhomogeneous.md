---
property: homogeneous
value: false
status: lean
lean: TopologyByExample.OctonionPrisms.nonhomogeneous
lean_proof: "TopologyByExample.OctonionPrisms.nonhomogeneous circle o hf"
---
*With attachments.* Deleting any gluing point separates the rest
of its attachment from the rest of the space. This is impossible
in a [compact homogeneous space](../../../theorems/compact-homogeneous-implies-no-cut-point.md),
and the space is [compact](compact.md).

*The prism alone.* Translations act transitively on the compact
[CW-complex](cw.md) $G$, so $G$ is a
[manifold without boundary](../../../theorems/cw-compact-homogeneous-implies-manifold.md),
say of dimension $n$. Compare the integral local homology groups
$$
H_{n+2}(P,P\setminus\{z\})
$$
at $z=(1,1/2,1/2)$ and $z=(1,1/2,0)$. Excision allows us to
compute in a ball about the first point and a half-ball about the
second point. The punctured ball retracts onto an $(n+1)$-sphere,
so the exact sequence of the pair gives $\mathbb Z$ at the first
point. The half-ball and the half-ball punctured at its boundary
centre both contract to an interior point by straight lines, giving
zero at the second point. A homeomorphism taking one point to the
other would induce an isomorphism of these groups. $\blacksquare$
