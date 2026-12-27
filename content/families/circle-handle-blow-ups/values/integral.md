---
property: torsion-free-homology
value: true
when: [integral]
status: lean
lean: TopologyByExample.BlowUp.Examples.CircleHandle.homology
lean_proof: "(TopologyByExample.BlowUp.Examples.CircleHandle.homology k r).mpr h_integral"
---
The [ordinary blow-up has torsion-free integral homology](../../order-complex-blow-ups/values/integral.md).
The [comparison with the ordinary blow-up](../../../theorems/blow-up-sphere-product-homology.md)
adds one infinite cyclic summand in each of degrees $1,d-1$,
leaving all positive degrees torsion free. $\blacksquare$
