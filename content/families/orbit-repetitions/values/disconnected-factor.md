---
property: locally-connected
value: false
when: [disconnected]
status: lean
lean: TopologyByExample.OrbitRepetition.locallyConnected_iff
lean_proof: 'fun h ↦ h_disconnected (TopologyByExample.OrbitRepetition.locallyConnected_iff.mp h).1'
---
By the [local connectedness criterion](../results/locally-connected.md)
a connected neighbourhood would project onto all of $X$ in some
coordinate, contradicting disconnectedness of $X$. $\blacksquare$
