---
property: torsion-free-fundamental-group
value: true
when: [free]
status: lean
lean: TopologyByExample.ManifoldProducts.torsionFree
lean_proof: "(TopologyByExample.ManifoldProducts.torsionFree m odd).mpr h_free"
---
The [projection from $M(H)$](connected.md) gives the
[torsion-free Higman group](../../../spaces/higman-order-complex/torsion-free-fundamental-group.md).
The other possible factors are $M(C)$, with infinite cyclic
fundamental group, and $T$ and $S^d$, with
[trivial fundamental groups](abelian.md). Thus
[the product has torsion-free fundamental group](../../../theorems/product-torsion-free-fundamental-group.md).
$\blacksquare$
