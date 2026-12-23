---
property: cardinality-c
when: [power]
value: false
status: lean
lean: TopologyByExample.Layered.mk_eq
lean_proof: "fun h ↦ (Cardinal.cantor _).ne (h.symm.trans (TopologyByExample.Layered.mk_eq.trans h_power))"
---
The underlying set is $X$, which has cardinality $2^{\mathfrak c}>\mathfrak c$. $\blacksquare$
