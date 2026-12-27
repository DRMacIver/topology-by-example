---
property: ultranormal
when: [rich, label-nonregular]
value: false
status: lean
lean: TopologyByExample.FibrePatches.Carrier.ultranormal_iff
lean_proof: 'fun h ↦ h_label_nonregular ((TopologyByExample.FibrePatches.Carrier.ultranormal_iff D h_rich).mp h)'
---
Ultranormality would imply regularity of $Y$ by the
[label criterion](../results/criteria.md). $\blacksquare$
