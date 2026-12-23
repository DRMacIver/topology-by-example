---
property: cardinality-less-than-c
when: [power]
value: false
status: lean
lean: TopologyByExample.Layered.mk_eq
lean_proof: "fun h ↦ (h.trans (Cardinal.cantor _)).ne (TopologyByExample.Layered.mk_eq.trans h_power)"
---
The underlying set is $X$, which has cardinality $2^{\mathfrak c}>\mathfrak c$. $\blacksquare$
