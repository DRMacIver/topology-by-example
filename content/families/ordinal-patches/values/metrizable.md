---
property: metrizable
when: [small-carrier]
value: true
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.metrizable
lean_proof: 'by obtain ⟨A, hA, hc⟩ := h_small_carrier; exact hA.metrizable hc'
---
The [size test](../results/small-carrier.md) applies
since the carrier is countable. $\blacksquare$
