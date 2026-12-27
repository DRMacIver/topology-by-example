---
property: trivial-first-homology
value: false
when: [nontrivial]
status: lean
lean: TopologyByExample.BlowUp.Examples.first
lean_proof: "fun h ↦ h_nontrivial ((TopologyByExample.BlowUp.Examples.first k r).mp h)"
---
The first integral homology of $|L|$ has
[an element of order two](../../torsion-prisms/values/not-first.md).
This persists in the [product with $|I|$](../../../theorems/order-complex-product.md)
by retraction. The [fundamental group isomorphism](../results/fundamental-group.md)
induces an isomorphism of abelianisations, so the element also
survives in $H_1(B;\mathbb Z)$. $\blacksquare$
