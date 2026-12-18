---
property: cardinality-c
value: true
status: lean
when: [uncountable, continuum]
lean: TopologyByExample.LexCubeWedge.cardinality
lean_proof: "by rw [TopologyByExample.LexCubeWedge.cardinality (h_continuum.ge)]; exact h_continuum"
---
Each arm has [cardinality $\mathfrak c$](../../../spaces/lexicographic-hilbert-cube/cardinality-c.md).
A choice of one point off $p$ in each arm gives the lower bound $|I|$.
The upper bound $|I|\cdot\mathfrak c$ equals $|I|$. $\blacksquare$
