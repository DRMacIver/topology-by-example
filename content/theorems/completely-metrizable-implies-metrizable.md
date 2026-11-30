---
name: Completely metrizable spaces are metrizable
kind: implication
hypotheses: [completely-metrizable]
conclusion: metrizable
status: lean
lean: TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace
cross_ids:
  pi-base: [T000077]
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md) space is
[metrizable](../properties/metrizable.md).

## Proof

A complete metric inducing the topology is in particular a metric inducing the
topology. $\blacksquare$
