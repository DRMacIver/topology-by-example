---
property: cardinality-c
value: true
status: lean
when: [uncountable, continuum]
lean: TopologyByExample.SheetWedge.size
lean_proof: "by rw [TopologyByExample.SheetWedge.size (h_continuum.ge)]; exact h_continuum"
---
For infinite $I$ there are $|I|$ arms. Each arm has at least two and at most $\mathfrak c$ points.
Thus the wedge has cardinality between $|I|$ and
$|I|\cdot\mathfrak c=|I|$, giving $\mathfrak c$ points. $\blacksquare$
