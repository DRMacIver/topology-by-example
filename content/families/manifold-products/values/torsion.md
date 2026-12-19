---
property: torsion-free-fundamental-group
value: false
when: [torsion]
status: lean
lean: TopologyByExample.ManifoldProducts.torsionFree
lean_proof: "fun h ↦ h_torsion ((TopologyByExample.ManifoldProducts.torsionFree m odd).mp h)"
---
The [fundamental group of $|I|$ has torsion](../../../spaces/poincare-homology-sphere-minus-open-ball/torsion-free-fundamental-group.md).
It embeds in the fundamental groups of $|W|$ and $|C\times I|$
by the [retractions onto $|I|$](nonabelian.md). Thus $M(I)$,
$M(W)$ and $M(C\times I)$ all have torsion in their
[fundamental groups](connected.md). The remaining possibility
$M(C)\times R$ has a factor with
[fundamental group of order two](../../../spaces/real-projective-plane/finite-fundamental-group.md).
All factors are nonempty, so the
[torsion survives in the product](../../../theorems/product-torsion-free-fundamental-group.md).
$\blacksquare$
