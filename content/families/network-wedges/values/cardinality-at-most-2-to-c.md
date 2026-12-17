---
property: cardinality-at-most-2-to-c
value: false
status: lean
when: [uncountable, large]
lean: TopologyByExample.NetworkWedge.cardinality
lean_proof: "by rw [TopologyByExample.NetworkWedge.cardinality ((Cardinal.cantor _).le.trans h_large.le)]; exact h_large.not_ge"
---
Each arm has at most $\mathfrak c$ points by second countability.
A choice of one point off $p$ in each arm gives the lower bound $|I|$.
The upper bound $|I|\cdot\mathfrak c$ equals $|I|$. $\blacksquare$
