---
property: torsion-free-fundamental-group
value: false
when: [torsion]
status: lean
lean: TopologyByExample.BlowUp.Examples.torsionFree
lean_proof: "fun h ↦ h_torsion ((TopologyByExample.BlowUp.Examples.torsionFree k r).mp h)"
---
Each $|P|$ in these cases retracts onto a copy of $|I|$.
For the wedge collapse the other summand, and for a
[product](../../../theorems/order-complex-product.md) project away
the extra factor first. Thus an
[element of finite order greater than one](../../../spaces/poincare-homology-sphere-minus-open-ball/torsion-free-fundamental-group.md)
survives in $\pi_1|P|$ and hence in
[$\pi_1 B$](../results/fundamental-group.md). $\blacksquare$
