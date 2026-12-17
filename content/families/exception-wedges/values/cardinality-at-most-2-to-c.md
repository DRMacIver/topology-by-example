---
property: cardinality-at-most-2-to-c
value: false
status: lean
when: [uncountable, large]
lean: TopologyByExample.ExceptionWedge.cardinality
lean_proof: "by rw [TopologyByExample.ExceptionWedge.cardinality b ((Cardinal.cantor _).le.trans h_large.le)]; exact h_large.not_ge"
---
Each arm has at least two and at most $\mathfrak c$ points.
Thus the wedge has cardinality between $|I|$ and
$|I|\cdot\mathfrak c=|I|$, giving more than $2^{\mathfrak c}$ points. $\blacksquare$
