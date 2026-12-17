---
property: cardinality-c
value: true
status: lean
when: [uncountable, continuum]
lean: TopologyByExample.ExceptionWedge.cardinality
lean_proof: "by rw [TopologyByExample.ExceptionWedge.cardinality b (h_continuum.ge)]; exact h_continuum"
---
Each arm has at least two and at most $\mathfrak c$ points.
Thus the wedge has cardinality between $|I|$ and
$|I|\cdot\mathfrak c=|I|$, giving $\mathfrak c$ points. $\blacksquare$
