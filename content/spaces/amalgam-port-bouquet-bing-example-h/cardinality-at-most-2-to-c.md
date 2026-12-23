---
value: false
status: lean
lean: TopologyByExample.LiphamPort.cardinality
lean_proof: "fun h ↦ TopologyByExample.BingExampleH.not_cardinality_atMost ((le_max_left _ _).trans ((TopologyByExample.LiphamPort.cardinality _).symm.trans_le h))"
---
The space $X$ contains $B$, which [has more than $2^{\mathfrak c}$ points](../bing-example-h/cardinality-at-most-2-to-c.md). $\blacksquare$
