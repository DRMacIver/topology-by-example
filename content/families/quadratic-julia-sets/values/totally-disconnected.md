---
property: totally-disconnected
value: true
status: lean
lean: TopologyByExample.isTotallyDisconnected_filledJuliaSet_of_notMem
when: [escaping]
lean_proof: 'by rw [TopologyByExample.juliaSet_eq_filledJuliaSet_of_notMem h_escaping]; exact totallyDisconnectedSpace_subtype_iff.mpr (TopologyByExample.isTotallyDisconnected_filledJuliaSet_of_notMem h_escaping)'
---
Distinct binary sequences differ at a coordinate. The two values at that coordinate
separate them by clopen sets. Transfer this separation by the
[Cantor homeomorphism](../results/cantor.md). $\blacksquare$
