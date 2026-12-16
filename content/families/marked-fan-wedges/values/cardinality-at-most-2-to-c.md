---
property: cardinality-at-most-2-to-c
value: false
status: lean
when: [uncountable, large]
lean: TopologyByExample.MarkedFanWedge.Fans.cardinality
lean_proof: "by rw [TopologyByExample.MarkedFanWedge.Fans.cardinality ((Cardinal.cantor _).le.trans h_large.le)]; exact h_large.not_ge"
---
Each copy of $X$ has $|I|$ points since the extra index does not
change the infinite cardinal and each fan has between two and
$\mathfrak c$ points. The marked wedge contains a copy of $X$ and
is a union of countably many copies, so has cardinality $|I|$.
$\blacksquare$
