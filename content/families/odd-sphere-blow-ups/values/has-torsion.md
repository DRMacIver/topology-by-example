---
property: torsion-free-homology
value: false
when: [has-torsion]
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.homology
lean_proof: "fun h ↦ h_has_torsion ((TopologyByExample.BlowUp.Examples.Handled.homology k r).mp h)"
---
For these orders the positive integral homology of the
[ordinary blow-up](../../order-complex-blow-ups/index.md)
[has torsion in at least one degree](../../order-complex-blow-ups/values/has-torsion.md). The
[splitting for a sphere product](../../../theorems/blow-up-sphere-product-homology.md)
adds only free summands in degrees $3$ and $d-3\ge5$,
so the same conclusion holds for $T$. $\blacksquare$
