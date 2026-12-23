---
property: cardinality-c
when: [power]
value: false
status: lean
lean: TopologyByExample.SigmaPowers.card_power
lean_proof: "fun h ↦ (Cardinal.cantor _).ne (h.symm.trans (TopologyByExample.SigmaPowers.card_power h_power))"
---
Fix $m\ne e$. The functions with value $m$ at one coordinate and $e$ elsewhere are $2^{\mathfrak c}>\mathfrak c$ points. $\blacksquare$
