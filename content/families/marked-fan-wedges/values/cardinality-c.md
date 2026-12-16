---
property: cardinality-c
value: true
status: lean
when: [uncountable, continuum]
lean: TopologyByExample.MarkedFanWedge.Fans.cardinality
lean_proof: "by rw [TopologyByExample.MarkedFanWedge.Fans.cardinality (h_continuum.ge)]; exact h_continuum"
---
Each copy of $X$ has $|I|$ points since the extra index does not
change the infinite cardinal and each fan has between two and
$\mathfrak c$ points. The marked wedge contains a copy of $X$ and
is a union of countably many copies, so has cardinality $|I|$.
$\blacksquare$
