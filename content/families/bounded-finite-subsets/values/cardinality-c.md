---
property: cardinality-c
value: true
status: lean
lean: TopologyByExample.FiniteLevels.Point.cardinality
lean_proof: '(TopologyByExample.FiniteLevels.Point.cardinality (D := D) h_several).trans h_continuum'
when: [several, continuum]
---
The [cardinality calculation](../results/sizes.md) gives
$|B_{k,n}(D)|=|D|$. $\blacksquare$
