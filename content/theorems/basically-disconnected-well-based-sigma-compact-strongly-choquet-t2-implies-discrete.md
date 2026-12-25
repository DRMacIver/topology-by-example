---
name: Basically disconnected well-based σ-compact strongly Choquet Hausdorff spaces are discrete
kind: implication
hypotheses:
  - basically-disconnected
  - well-based
  - sigma-compact
  - strongly-choquet
  - t2
conclusion: discrete
status: lean
lean: TopologyByExample.countable_discrete_of_basicallyDisconnected_wellBased_sigmaCompact_stronglyChoquet_t2
lean_proof: (TopologyByExample.countable_discrete_of_basicallyDisconnected_wellBased_sigmaCompact_stronglyChoquet_t2).2
---
## Statement

Every [basically disconnected](../properties/basically-disconnected.md), [well-based](../properties/well-based.md), [σ-compact](../properties/sigma-compact.md), [strongly Choquet](../properties/strongly-choquet.md), [Hausdorff](../properties/t2.md) space is [discrete](../properties/discrete.md).

## Proof

As shown in [basically disconnected well-based σ-compact strongly Choquet Hausdorff spaces are countable](basically-disconnected-well-based-sigma-compact-strongly-choquet-t2-implies-countable.md), the set $S$ of isolated points of $X$ equals $X$. Hence every singleton is open, and $X$ is discrete. $\blacksquare$
