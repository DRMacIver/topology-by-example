---
property: trivial-first-homology
value: false
when: [nontrivial]
status: lean
lean: TopologyByExample.BlowUp.Examples.Handled.first
lean_proof: "fun h ↦ h_nontrivial ((TopologyByExample.BlowUp.Examples.Handled.first k r).mp h)"
---
For these orders the positive integral homology of the
[ordinary blow-up](../../order-complex-blow-ups/index.md)
is [nonzero in degree one](../../order-complex-blow-ups/values/nontrivial.md). The
[splitting for a sphere product](../../../theorems/blow-up-sphere-product-homology.md)
adds only free summands in degrees $3$ and $d-3\ge5$,
so the same conclusion holds for $T$. $\blacksquare$
