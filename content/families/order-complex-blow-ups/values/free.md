---
property: torsion-free-fundamental-group
value: true
when: [free]
status: lean
lean: TopologyByExample.BlowUp.Examples.torsionFree
lean_proof: "(TopologyByExample.BlowUp.Examples.torsionFree k r).mpr h_free"
---
The groups of
[$|H|$](../../../spaces/higman-order-complex/torsion-free-fundamental-group.md)
and [$|L|$](../../torsion-prisms/values/torsion-free.md)
are torsion free. The group of
[$|D|$](../../../spaces/suspended-projective-plane/simply-connected.md)
is trivial, so taking its [product with $|H|$](../../../theorems/order-complex-product.md)
does not change the latter group. Now use the
[fundamental group calculation](../results/fundamental-group.md).
$\blacksquare$
