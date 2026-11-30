---
name: Metrizable spaces are submetrizable
kind: implication
hypotheses: [metrizable]
conclusion: submetrizable
status: lean
lean: TopologyByExample.SubmetrizableSpace.of_metrizableSpace
cross_ids:
  pi-base: [T000407]
---
## Statement

Every [metrizable](../properties/metrizable.md) space is
[submetrizable](../properties/submetrizable.md).

## Proof

The topology of a metrizable space is itself a metrizable topology coarser than (indeed equal
to) the topology of the space. $\blacksquare$
