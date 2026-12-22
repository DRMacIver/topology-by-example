---
property: cardinality-c
value: true
status: lean
when: [uncountable, continuum]
lean: TopologyByExample.LayeredWedge.size
lean_proof: "by rw [TopologyByExample.LayeredWedge.size b (h_continuum.ge)]; exact h_continuum"
---
For infinite $I$ there are $|I|$ arms. Each arm has at least two and at most $\mathfrak c$ points.
Thus the wedge has cardinality between $|I|$ and
$|I|\cdot\mathfrak c=|I|$, giving $\mathfrak c$ points. $\blacksquare$
