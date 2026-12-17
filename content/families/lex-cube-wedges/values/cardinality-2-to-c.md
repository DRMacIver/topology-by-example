---
property: cardinality-2-to-c
value: true
status: lean
when: [uncountable, power]
lean: TopologyByExample.LexCubeWedge.cardinality
lean_proof: "by rw [TopologyByExample.LexCubeWedge.cardinality ((Cardinal.cantor _).le.trans h_power.ge)]; exact h_power"
---
Each arm has [cardinality $\mathfrak c$](../../../spaces/lexicographic-hilbert-cube/cardinality-c.md).
A choice of one point off $p$ in each arm gives the lower bound $|I|$.
The upper bound $|I|\cdot\mathfrak c$ equals $|I|$. $\blacksquare$
