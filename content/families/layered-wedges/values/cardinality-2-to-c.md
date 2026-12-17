---
property: cardinality-2-to-c
value: true
status: lean
when: [uncountable, power]
lean: TopologyByExample.LayeredWedge.size
lean_proof: "by rw [TopologyByExample.LayeredWedge.size b ((Cardinal.cantor _).le.trans h_power.ge)]; exact h_power"
---
For infinite $I$ there are $|I|$ arms. Each arm has at least two and at most $\mathfrak c$ points.
Thus the wedge has cardinality between $|I|$ and
$|I|\cdot\mathfrak c=|I|$, giving $2^{\mathfrak c}$ points. $\blacksquare$
