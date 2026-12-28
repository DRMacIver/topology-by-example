---
property: countably-paracompact
when: [rich, label-regular]
value: true
status: lean
lean: TopologyByExample.FibrePatches.Carrier.paracompact_iff
lean_proof: '(TopologyByExample.FibrePatches.Carrier.paracompact_iff D h_rich).mpr h_label_regular'
---
By the [label criterion](../results/criteria.md), regularity of
$Y$ gives countable paracompactness of $K$. $\blacksquare$
