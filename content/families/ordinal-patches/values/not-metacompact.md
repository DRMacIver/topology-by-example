---
property: metacompact
when: [large-carrier]
value: false
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.metacompact_iff
lean_proof: 'by obtain ⟨A, hA, hc⟩ := h_large_carrier; exact fun h ↦ hc (hA.metacompact_iff.mp h)'
---
Metacompactness would force the [carrier to be countable](../results/small-carrier.md). $\blacksquare$
