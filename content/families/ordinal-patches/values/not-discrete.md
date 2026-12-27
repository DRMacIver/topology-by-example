---
property: discrete
when: [infinite-carrier]
value: false
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.discrete_iff
lean_proof: 'by obtain ⟨A, hA, hc⟩ := h_infinite_carrier; exact fun h ↦ hc (hA.discrete_iff.mp h)'
---
Discreteness would force the [carrier to be finite](../results/small-carrier.md). $\blacksquare$
