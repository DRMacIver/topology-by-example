---
property: normal
when: [rich, label-nonregular]
value: false
status: lean
lean: TopologyByExample.FibrePatches.Carrier.normal_iff
lean_proof: 'fun h ↦ h_label_nonregular ((TopologyByExample.FibrePatches.Carrier.normal_iff D h_rich).mp h)'
---
By the [label criterion](../results/criteria.md), normality would
force regularity of $Y$. $\blacksquare$
