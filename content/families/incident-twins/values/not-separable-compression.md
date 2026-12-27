---
property: separable-compression
when: [selective, many]
value: false
status: lean
lean: TopologyByExample.IncidentTwins.Graph.compression_iff
lean_proof: 'fun h ↦ h_many ((TopologyByExample.IncidentTwins.Graph.compression_iff G h_selective).mp h)'
---
A separable compression would force $A$ to be countable by
the [metric criterion](../results/metrics.md). $\blacksquare$
