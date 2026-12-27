---
property: torsion-free-homology
value: false
when: [has-torsion]
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.homology
lean_proof: "fun h ↦ h_has_torsion ((TopologyByExample.BlowUp.Examples.CircleHandle.homology k r).mp h)"
---
In some positive degree the
[ordinary blow-up has torsion in integral homology](../../order-complex-blow-ups/values/has-torsion.md).
That group is a [direct summand](../../../theorems/blow-up-sphere-product-homology.md)
of the group for $T$ in the same degree. $\blacksquare$
