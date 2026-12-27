---
property: countably-paracompact
when: [carrier]
value: true
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.countably_paracompact
lean_proof: 'by obtain ⟨A, hA⟩ := h_carrier; exact hA.countably_paracompact'
---
The [carrier is countably compact](../results/carrier.md), hence
[countably paracompact](../../../theorems/countably-compact-implies-countably-paracompact.md).
On the other clopen summand use the refinement by singletons.
Combining the two locally finite open refinements gives one
on the whole space. $\blacksquare$
