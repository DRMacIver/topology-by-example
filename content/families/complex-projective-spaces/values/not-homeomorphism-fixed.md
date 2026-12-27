---
property: homeomorphism-fixed-point-property
value: false
when: [odd]
status: lean
lean: TopologyByExample.BlowUp.CP.fixed_iff
lean_proof: 'fun h ↦ (Nat.not_even_iff_odd.mpr h_odd) ((TopologyByExample.BlowUp.CP.fixed_iff n).2.mp h)'
---
The [involution on lines](../results/involution.md) is a
homeomorphism with no fixed point. $\blacksquare$
