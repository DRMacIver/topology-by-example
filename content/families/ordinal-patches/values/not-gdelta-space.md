---
property: gdelta-space
when: [large-carrier]
value: false
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.gdelta_iff
lean_proof: 'by obtain ⟨A, hA, hc⟩ := h_large_carrier; exact fun h ↦ hc (hA.gdelta_iff.mp h)'
---
If all closed sets were $G_\delta$, the
[carrier would be countable](../results/small-carrier.md). $\blacksquare$
