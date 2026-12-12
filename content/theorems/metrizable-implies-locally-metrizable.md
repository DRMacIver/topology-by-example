---
name: Metrizable spaces are locally metrizable
kind: implication
hypotheses: [metrizable]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.LocallyMetrizableSpace.of_metrizable
---
## Statement

Every [metrizable](../properties/metrizable.md) space is [locally metrizable](../properties/locally-metrizable.md).

## Proof

The whole space, with its original topology, is a metrizable neighbourhood of each point. $\blacksquare$
