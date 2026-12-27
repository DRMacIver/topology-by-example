---
property: gdelta-diagonal
when: [large-carrier]
value: false
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.diagonal_iff
lean_proof: 'by obtain ⟨A, hA, hc⟩ := h_large_carrier; exact fun h ↦ hc (hA.diagonal_iff.mp h)'
---
A $G_\delta$-diagonal would force the [carrier to be countable](../results/small-carrier.md). $\blacksquare$
