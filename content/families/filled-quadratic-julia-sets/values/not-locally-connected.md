---
property: locally-connected
value: false
status: lean
lean: TopologyByExample.locallyConnectedSpace_filledJuliaSet_iff_juliaSet
when: [escaping]
lean_proof: '(TopologyByExample.locallyConnectedSpace_filledJuliaSet_iff_juliaSet c).not.mpr (TopologyByExample.not_locallyConnectedSpace_juliaSet_of_notMem h_escaping)'
---
The [full shift](../results/shift.md) has no isolated points and has only singletons as nonempty connected subsets. $\blacksquare$
