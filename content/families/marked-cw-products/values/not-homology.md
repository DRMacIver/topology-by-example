---
property: torsion-free-homology
value: false
when: [torsion-factor]
status: lean
lean: TopologyByExample.CWProducts.homology
lean_proof: "fun h ↦ h_torsion_factor ((TopologyByExample.CWProducts.homology m).mp h)"
---
Since $H_1(R;\mathbb Z)=\mathbb Z/2$, suspension gives
$H_2(T;\mathbb Z)=\mathbb Z/2$. One of these spaces is a retract. $\blacksquare$
