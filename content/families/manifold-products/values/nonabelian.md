---
property: abelian-fundamental-group
value: false
when: [nonabelian]
status: lean
lean: TopologyByExample.ManifoldProducts.abelian
lean_proof: "fun h ↦ h_nonabelian ((TopologyByExample.ManifoldProducts.abelian m odd).mp h)"
---
The fundamental groups of [$|I|$](../../../spaces/poincare-homology-sphere-minus-open-ball/abelian-fundamental-group.md)
and [$|H|$](../../../spaces/higman-order-complex/abelian-fundamental-group.md)
are nonabelian. Both $|W|$ and $|C\times I|$ retract onto a copy
of $|I|$, by collapsing the other wedge summand or by projecting
from the [product](connected.md). Hence their fundamental groups
contain a nonabelian subgroup.

The [projection from $M(P)$](connected.md) preserves the fundamental
group. Each $Y$ in these cases contains one of the four resulting
manifolds as a factor. All factors are nonempty, so the
[product has nonabelian fundamental group](../../../theorems/product-abelian-fundamental-group.md).
$\blacksquare$
