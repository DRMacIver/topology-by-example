---
property: locally-connected
value: true
status: lean
lean: TopologyByExample.locallyConnectedSpace_filledJuliaSet_iff_juliaSet
when: [locally-connected]
lean_proof: '(TopologyByExample.locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).mpr h_locally_connected'
---
Use the [local connectedness equivalence](../results/local-connectedness.md) and the hypothesis on $J_c$. $\blacksquare$
