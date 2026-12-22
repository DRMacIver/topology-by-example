---
property: torsion-free-homology
value: false
when: [product]
status: lean
lean: TopologyByExample.CWPerfect.homology
lean_proof: "fun h ↦ (TopologyByExample.CWPerfect.homology odd torsion o hf).mp h h_product"
---
The [torus attachment](../../torsion-prisms/values/homology.md)
has $H_2(D)\cong\mathbb Z/2$. This embeds in $H_2(B_d\times D)$
since [projection onto $D$ has a section](../../../theorems/product-torsion-free-homology-reflects.md).
The [deformation retraction](../index.md) preserves the torsion.
$\blacksquare$
