---
property: trivial-first-homology
value: false
when: [klein]
status: lean
lean: TopologyByExample.TorsionPrisms.first
lean_proof: "fun h ↦ h_klein ((TopologyByExample.TorsionPrisms.first m o).mp h)"
---
The fibre of the Klein bottle gives a class of order two in
[$H_1(K;\mathbb Z)$](homology.md). It survives in the whole space
since $K$ is a retract, by first [retracting to $Y$](../index.md)
and then projecting to $K$ in the product cases. $\blacksquare$
