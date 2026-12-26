---
property: locally-connected
value: false
when: [not-locally-connected]
status: lean
lean: TopologyByExample.OrbitRepetition.locallyConnected_of
lean_proof: 'fun h ↦ h_not_locally_connected (TopologyByExample.OrbitRepetition.locallyConnected_of h)'
---
The [local connectedness criterion](../results/locally-connected.md)
would force the factor to be locally connected. $\blacksquare$
