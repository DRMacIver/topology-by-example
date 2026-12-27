---
property: torsion-free-homology
value: false
when: [has-torsion]
status: lean
lean: TopologyByExample.BlowUp.Examples.homology
lean_proof: "fun h ↦ h_has_torsion ((TopologyByExample.BlowUp.Examples.homology k r).mp h)"
---
The initial order complex retracts onto $|D|$ or $|L|$ by the
[product description](../../../theorems/order-complex-product.md).
These have elements of order two in
[degree two](../../../spaces/suspended-projective-plane/torsion-free-homology.md)
and [degree one](../../torsion-prisms/values/not-first.md)
respectively. Thus $|P|$ has torsion in its integral homology, and
[the construction preserves it](../../../theorems/blow-up-around-torsion.md).
$\blacksquare$
