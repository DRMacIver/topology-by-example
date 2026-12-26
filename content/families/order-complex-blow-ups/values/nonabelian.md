---
property: abelian-fundamental-group
value: false
when: [other]
status: lean
lean: TopologyByExample.BlowUp.Examples.abelian
lean_proof: "fun h ↦ h_other ((TopologyByExample.BlowUp.Examples.abelian k r).mp h)"
---
Each of
[$|I|$](../../../spaces/poincare-homology-sphere-minus-open-ball/abelian-fundamental-group.md),
[$|H|$](../../../spaces/higman-order-complex/abelian-fundamental-group.md)
and [$|L|$](../../torsion-prisms/values/nonabelian.md) has
nonabelian fundamental group. The wedge $|W|$ retracts onto a
copy of $|I|$. Each [product realisation](../../../theorems/order-complex-product.md)
retracts onto either factor. Thus every $|P|$ here contains one
of these three groups as a subgroup of its fundamental group.
Apply the [group isomorphism](../results/fundamental-group.md).
$\blacksquare$
