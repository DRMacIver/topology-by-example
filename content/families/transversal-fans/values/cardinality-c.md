---
property: cardinality-c
when: [full, short]
value: true
status: lean
lean: TopologyByExample.TransversalFans.Data.ShortCodes.size
lean_proof: 'by let := h_full.1; exact TopologyByExample.TransversalFans.Data.ShortCodes.size h_short.2 h_short.1'
---
The [node count](../results/counting.md) gives the upper
bound. The [tips](closed-discrete-continuum.md) give the lower
bound. $\blacksquare$
