---
property: connected
value: false
when: [disconnected]
status: lean
lean: TopologyByExample.OrbitRepetition.connected_iff
lean_proof: 'fun h ↦ h_disconnected (TopologyByExample.OrbitRepetition.connected_iff.mp h)'
---
The [connectedness criterion](../results/connected.md) would force
the factor to be connected. $\blacksquare$
