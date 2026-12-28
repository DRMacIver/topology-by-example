---
property: countably-paracompact
when: [rich, label-nonregular]
value: false
status: lean
lean: TopologyByExample.FibrePatches.Carrier.paracompact_iff
lean_proof: 'fun h ↦ h_label_nonregular ((TopologyByExample.FibrePatches.Carrier.paracompact_iff D h_rich).mp h)'
---
Countable paracompactness of the carrier would force
[regularity of the labels](../results/forcing-regularity.md). $\blacksquare$
