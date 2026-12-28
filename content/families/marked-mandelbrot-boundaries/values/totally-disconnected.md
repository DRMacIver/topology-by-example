---
property: totally-disconnected
value: true
status: lean
lean: TopologyByExample.isTotallyDisconnected_frontier_markedMandelbrotSet_iff
when: [cantor]
lean_proof: 'totallyDisconnectedSpace_subtype_iff.mpr (TopologyByExample.isTotallyDisconnected_frontier_markedMandelbrotSet_iff.mpr h_cantor)'
---
The [component correspondence](../results/components.md) preserves the
diameter of each component. A component is a singleton precisely when
its diameter is zero. $\blacksquare$
