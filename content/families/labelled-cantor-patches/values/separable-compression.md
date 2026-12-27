---
property: separable-compression
when: [rich, label-submetrizable]
value: true
status: lean
lean: TopologyByExample.FibrePatches.Carrier.compression
lean_proof: 'TopologyByExample.FibrePatches.Carrier.compression D h_rich (TopologyByExample.FibrePatches.Carrier.of_submetrizable D h_label_submetrizable)'
---
The carrier is [submetrizable](submetrizable.md), so a coarser
metric has the diagonal as its zero set. Its
[square has countable extent](../results/square.md).
Apply the [zero-set theorem](../../../theorems/square-extent-zero-diagonal.md). $\blacksquare$
