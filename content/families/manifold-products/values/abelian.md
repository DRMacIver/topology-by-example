---
property: abelian-fundamental-group
value: true
when: [abelian]
status: lean
lean: TopologyByExample.ManifoldProducts.abelian
lean_proof: "(TopologyByExample.ManifoldProducts.abelian m odd).mpr h_abelian"
---
By the [projection to the original complex](connected.md),
$\pi_1 M(C)\cong\mathbb Z$ since $|C|$ is the wedge of a circle
and a two-sphere. Also $T=M(D)$ is simply connected since $|D|$
is the [suspension of the projective plane](../../../spaces/suspended-projective-plane/simply-connected.md).
The fundamental group of $R$ is
[cyclic of order two](../../../spaces/real-projective-plane/abelian-fundamental-group.md).
Both [$S^2$](../../../spaces/sphere/simply-connected.md) and
[$S^3$](../../../spaces/three-sphere/simply-connected.md) are simply connected.
Thus each factor has abelian fundamental group, and so does
[the product](../../../theorems/product-abelian-fundamental-group.md).
$\blacksquare$
