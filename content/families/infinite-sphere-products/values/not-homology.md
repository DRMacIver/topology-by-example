---
property: torsion-free-homology
value: false
when: [torsion-homology]
status: lean
lean: TopologyByExample.InfiniteSphereProducts.homology
lean_proof: "fun h ↦ h_torsion_homology ((TopologyByExample.InfiniteSphereProducts.homology b o a).mp h)"
---
For $M$ the [abelianisation](not-first.md) has torsion. For $L\times T$ the
retract $T$ contributes a copy of $\mathbb Z/2$ in degree two by suspension.
These classes survive since $B$ itself is a retract. $\blacksquare$
