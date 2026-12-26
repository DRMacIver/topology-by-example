---
property: abelian-fundamental-group
value: false
when: [other]
status: lean
lean: TopologyByExample.CWZeroExtension.abelian
lean_proof: "fun h ↦ h_other ((TopologyByExample.CWZeroExtension.abelian m s o).mp h)"
---
Apply the [fundamental group isomorphism](../results/fundamental-group.md).
The groups of [$D$](../../../spaces/dihedral-projective-bundle/abelian-fundamental-group.md),
[$K$](../../../spaces/poincare-homology-sphere-minus-open-ball/abelian-fundamental-group.md),
[$H$](../../../spaces/higman-order-complex/abelian-fundamental-group.md)
and [$L$](../../torsion-prisms/values/nonabelian.md) are nonabelian.
The group of $W$ contains that of $K$ since either summand is a retract. $\blacksquare$
