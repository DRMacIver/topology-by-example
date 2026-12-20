---
property: trivial-first-homology
value: true
when: [torus]
status: lean
lean: TopologyByExample.TorsionPrisms.first
lean_proof: "(TopologyByExample.TorsionPrisms.first m o).mpr h_torus"
---
The [Mayer–Vietoris calculation](homology.md) leaves the horizontal
circle as the sole generator of $H_1(|U|;\mathbb Z)$. The last gluing
kills this generator, giving $H_1(D;\mathbb Z)=0$. The space
[deformation retracts to $D$](../index.md). $\blacksquare$
