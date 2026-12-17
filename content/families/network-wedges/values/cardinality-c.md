---
property: cardinality-c
value: true
status: lean
when: [uncountable, continuum]
lean: TopologyByExample.NetworkWedge.cardinality
lean_proof: "by rw [TopologyByExample.NetworkWedge.cardinality (h_continuum.ge)]; exact h_continuum"
---
Each arm has at most $\mathfrak c$ points by second countability.
A choice of one point off $p$ in each arm gives the lower bound $|I|$.
The upper bound $|I|\cdot\mathfrak c$ equals $|I|$. $\blacksquare$
