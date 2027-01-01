---
name: Every completely metrizable space is completely quasi-metrizable
kind: implication
hypotheses: [completely-metrizable]
conclusion: completely-quasi-metrizable
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.of_completelyMetrizable
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md) space is [completely quasi-metrizable](../properties/completely-quasi-metrizable.md).

## Proof

For a compatible complete metric, symmetry makes every forward Cauchy sequence Cauchy. Its metric limit gives convergence in both directions. $\blacksquare$
