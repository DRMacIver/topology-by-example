---
property: cardinality-at-most-2-to-c
value: false
status: lean
when: [uncountable, large]
lean: TopologyByExample.LayeredWedge.size
lean_proof: "by rw [TopologyByExample.LayeredWedge.size b ((Cardinal.cantor _).le.trans h_large.le)]; exact h_large.not_ge"
---
For infinite $I$ there are $|I|$ arms. Each arm has at least two and at most $\mathfrak c$ points.
Thus the wedge has cardinality between $|I|$ and
$|I|\cdot\mathfrak c=|I|$, giving more than $2^{\mathfrak c}$ points. $\blacksquare$
