---
property: torsion-free-homology
value: true
when: [integral]
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.homology
lean_proof: "(TopologyByExample.BlowUp.Examples.Handled.homology k r).mpr h_integral"
---
For these orders the positive integral homology of the
[ordinary blow-up](../../order-complex-blow-ups/index.md)
is [torsion free](../../order-complex-blow-ups/values/integral.md). The
[splitting for a sphere product](../../../theorems/blow-up-sphere-product-homology.md)
adds only free summands in degrees $3$ and $d-3\ge5$,
so the same conclusion holds for $T$. $\blacksquare$
