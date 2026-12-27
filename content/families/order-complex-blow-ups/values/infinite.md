---
property: finite-fundamental-group
value: false
when: [infinite]
status: lean
lean: TopologyByExample.BlowUp.Examples.finite
lean_proof: "fun h ↦ h_infinite ((TopologyByExample.BlowUp.Examples.finite k r).mp h)"
---
The groups of
[$|W|$](../../../spaces/wedge-two-acyclic-icosahedral-complexes/finite-fundamental-group.md)
and [$|H|$](../../../spaces/higman-order-complex/finite-fundamental-group.md)
are infinite. The group of $|L|$ is
[nontrivial](../../torsion-prisms/values/nonabelian.md)
and [torsion free](../../torsion-prisms/values/torsion-free.md),
so is infinite too. One of these spaces is a retract of $|P|$
by the [product description](../../../theorems/order-complex-product.md).
Hence its infinite group embeds in the
[fundamental group of $B$](../results/fundamental-group.md).
$\blacksquare$
