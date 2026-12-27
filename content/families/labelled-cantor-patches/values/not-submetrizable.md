---
property: submetrizable
when: [rich, label-obstruction]
value: false
status: lean
lean: TopologyByExample.FibrePatches.Carrier.submetrizable_iff
lean_proof: 'fun h ↦ h_label_obstruction ((TopologyByExample.FibrePatches.Carrier.submetrizable_iff D h_rich).mp h)'
---
By [reflection](../results/reflection.md), a coarser metrizable
topology on $K$ would give one on $Y$. $\blacksquare$
