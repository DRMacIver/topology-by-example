---
property: cardinality-less-than-c
when: [power]
value: false
status: lean
lean: TopologyByExample.LayeredPairing.value_power
lean_proof: "fun h ↦ ((Cardinal.cantor Cardinal.continuum).trans_eq (TopologyByExample.LayeredPairing.value_power h_power).symm).not_gt h"
---
The orbits form a partition of the infinite set $X$ into sets with at most two points. So there are $|X|=2^{\mathfrak c}\ge\mathfrak c$ orbits. $\blacksquare$
