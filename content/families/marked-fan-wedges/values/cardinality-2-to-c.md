---
property: cardinality-2-to-c
value: true
status: lean
when: [uncountable, power]
lean: TopologyByExample.MarkedFanWedge.Fans.cardinality
lean_proof: "by rw [TopologyByExample.MarkedFanWedge.Fans.cardinality ((Cardinal.cantor _).le.trans h_power.ge)]; exact h_power"
---
Each copy of $X$ has $|I|$ points since the extra index does not
change the infinite cardinal and each fan has between two and
$\mathfrak c$ points. The marked wedge contains a copy of $X$ and
is a union of countably many copies, so has cardinality $|I|$.
$\blacksquare$
