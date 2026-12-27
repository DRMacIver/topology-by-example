---
property: totally-disconnected
value: false
status: lean
lean: TopologyByExample.isTotallyDisconnected_frontier_markedMandelbrotSet_iff
when: [nondegenerate]
lean_proof: 'fun h => h_nondegenerate (TopologyByExample.isTotallyDisconnected_frontier_markedMandelbrotSet_iff.mp (totallyDisconnectedSpace_subtype_iff.mp h))'
---
The [component correspondence](../results/components.md) preserves the
diameter of each component. A component is a singleton precisely when
its diameter is zero. $\blacksquare$
