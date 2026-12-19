---
property: finite-fundamental-group
value: true
when: [finite]
status: lean
lean: TopologyByExample.ManifoldProducts.finite
lean_proof: "(TopologyByExample.ManifoldProducts.finite m odd).mpr h_finite"
---
The [projection from $M(I)$](connected.md) identifies its fundamental
group with the [finite binary icosahedral group](../../../spaces/poincare-homology-sphere-minus-open-ball/finite-fundamental-group.md).
The other possible factors, $T$ and $S^d$, are
[simply connected](abelian.md). Thus in each case the
[product has finite fundamental group](../../../theorems/product-finite-fundamental-group.md).
$\blacksquare$
