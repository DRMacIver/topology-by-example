---
property: submetrizable
when: [rich]
value: false
status: lean
lean: TopologyByExample.TwinPatches.Carrier.not_submetrizable
lean_proof: 'TopologyByExample.TwinPatches.Carrier.not_submetrizable D h_rich'
---
By [countable extent](rich-extent.md) there is no closed
discrete subspace of cardinality $\mathfrak c$. Thus any
submetrizable carrier would have a
[separable metrizable compression](../../../theorems/submetrizable-no-closed-discrete-continuum-implies-separable-compression.md).
The identity map into that second countable Hausdorff topology
would be a continuous injection, contradicting
[coincidence of twins](../results/coincidence.md). $\blacksquare$
