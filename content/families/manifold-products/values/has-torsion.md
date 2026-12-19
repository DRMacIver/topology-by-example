---
property: torsion-free-homology
value: false
when: [has-torsion]
status: lean
lean: TopologyByExample.ManifoldProducts.homology
lean_proof: "fun h ↦ h_has_torsion ((TopologyByExample.ManifoldProducts.homology m odd).mp h)"
---
In the cases with a factor $T$, the
[section of the projection $M(D)\to |D|$](connected.md) exhibits
the suspension of the projective plane as a retract of $T$. Hence
its [class of order two in second homology](../../../spaces/suspended-projective-plane/torsion-free-homology.md)
survives in $H_2(T)$. In the remaining case $Y=M(C)\times R$,
the factor $R$ has [first integral homology of order two](../../../spaces/real-projective-plane/trivial-first-homology.md).
All factors are nonempty, so these
[classes survive in the product](../../../theorems/product-torsion-free-homology-reflects.md).
$\blacksquare$
