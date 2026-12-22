---
property: cardinality-2-to-c
value: true
status: lean
when: [uncountable, power]
lean: TopologyByExample.NetworkWedge.cardinality
lean_proof: "by rw [TopologyByExample.NetworkWedge.cardinality ((Cardinal.cantor _).le.trans h_power.ge)]; exact h_power"
---
Each arm has at most $\mathfrak c$ points by second countability.
A choice of one point off $p$ in each arm gives the lower bound $|I|$.
The upper bound $|I|\cdot\mathfrak c$ equals $|I|$. $\blacksquare$
