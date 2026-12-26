---
property: finite-fundamental-group
value: false
when: [infinite]
status: lean
lean: TopologyByExample.CWZeroExtension.finite
lean_proof: "fun h ↦ h_infinite ((TopologyByExample.CWZeroExtension.finite m s o).mp h)"
---
The [fundamental group](../results/fundamental-group.md) is that of $Y$.
Both [$W$](../../../spaces/wedge-two-acyclic-icosahedral-complexes/finite-fundamental-group.md)
and [$H$](../../../spaces/higman-order-complex/finite-fundamental-group.md)
have infinite fundamental groups. The group of $L$ is
[nonabelian](../../torsion-prisms/values/nonabelian.md)
and [torsion-free](../../torsion-prisms/values/torsion-free.md),
so every nonidentity element generates an infinite subgroup. $\blacksquare$
