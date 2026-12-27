---
property: totally-disconnected
when: [connected]
value: false
status: lean
lean: TopologyByExample.MooreTraces.Data.not_totally_disconnected
lean_proof: 'by have := h_connected.1; have := h_connected.2; exact TopologyByExample.MooreTraces.Data.not_totally_disconnected M'
---
The [copy of $X$](../results/embedding.md) is a connected
subspace with at least two points. $\blacksquare$
