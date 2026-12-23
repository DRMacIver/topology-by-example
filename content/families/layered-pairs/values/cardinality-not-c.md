---
property: cardinality-c
when: [power]
value: false
status: lean
lean: TopologyByExample.LayeredPairing.value_power
lean_proof: "fun h ↦ (Cardinal.cantor Cardinal.continuum).ne (h.symm.trans (TopologyByExample.LayeredPairing.value_power h_power))"
---
The orbits form a partition of the infinite set $X$ into sets with at most two points. So there are $|X|=2^{\mathfrak c}>\mathfrak c$ orbits. $\blacksquare$
