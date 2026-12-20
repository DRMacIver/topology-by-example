---
property: torsion-free-fundamental-group
value: false
when: [with-torsion]
status: lean
lean: TopologyByExample.InfiniteSphereProducts.torsionFree
lean_proof: "fun h ↦ h_with_torsion ((TopologyByExample.InfiniteSphereProducts.torsionFree b o a).mp h)"
---
For $M$ the [edge presentation](abelian.md) gives a direct factor of
order two. For $L\vee K$, the retract $K$ contributes the central involution
of the binary icosahedral group. $\blacksquare$
