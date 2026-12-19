---
property: finite-fundamental-group
value: false
when: [infinite]
status: lean
lean: TopologyByExample.ManifoldProducts.finite
lean_proof: "fun h ↦ h_infinite ((TopologyByExample.ManifoldProducts.finite m odd).mp h)"
---
Both the [wedge $|W|$](../../../spaces/wedge-two-acyclic-icosahedral-complexes/finite-fundamental-group.md)
and the [Higman complex $|H|$](../../../spaces/higman-order-complex/finite-fundamental-group.md)
have infinite fundamental group. The [circle summand of $|C|$](connected.md)
is a retract, so $\pi_1|C|$ contains a copy of $\mathbb Z$.
The same holds for $|C\times I|$ by projection to $|C|$ and inclusion
at a fixed vertex of $|I|$.

By the [fundamental group calculation](connected.md) one of these
infinite groups occurs as $\pi_1 M(P)$ for a factor $M(P)$ of $Y$.
All factors are nonempty, so the
[product has infinite fundamental group](../../../theorems/product-finite-fundamental-group.md).
$\blacksquare$
