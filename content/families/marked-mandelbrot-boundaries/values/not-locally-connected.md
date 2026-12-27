---
property: locally-connected
value: false
status: lean
lean: TopologyByExample.locallyConnectedSpace_frontier_markedMandelbrotSet_iff
when: [noncritical]
lean_proof: 'fun h => h_noncritical (TopologyByExample.locallyConnectedSpace_frontier_markedMandelbrotSet_iff.mp h)'
---
The [criterion](../results/local-connectivity.md) rules out local connectedness when $z\ne0$. $\blacksquare$
