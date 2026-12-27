---
property: submetrizable
when: [selective, many]
value: false
status: lean
lean: TopologyByExample.IncidentTwins.Graph.submetrizable_iff
lean_proof: 'fun h ↦ h_many ((TopologyByExample.IncidentTwins.Graph.submetrizable_iff G h_selective).mp h)'
---
The [coarser metric criterion](../results/metrics.md) requires
countably many anchor pairs. Here $A$ is uncountable. $\blacksquare$
