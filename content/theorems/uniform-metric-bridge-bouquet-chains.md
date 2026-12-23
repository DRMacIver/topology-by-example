---
name: Pseudocompactness and chains in uniform metric bridge bouquets
kind: transfer
operator: uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.separable]
  - [~result.countable-chain-condition]
  - [~result.pseudocompact]
  - [~result.strongly-connected]
status: lean
lean: TopologyByExample.MetricBridge.final_chains
lean_proof: "TopologyByExample.MetricBridge.final_chains (A := TopologyByExample.SequentialBridge.I) X"
---
## Statement

If $X$ is nonempty, then the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) over $X$ is not [separable](../properties/separable.md), does not satisfy the [countable chain condition](../properties/countable-chain-condition.md), and is neither [pseudocompact](../properties/pseudocompact.md) nor [strongly connected](../properties/strongly-connected.md).

## Proof

The projection of the bouquet onto its model, the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md) $Y$, is a continuous surjection. All four properties pass to continuous images, so it is enough that $Y$ has none of them. The space $Y$ is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md) and [not Lindelöf](../spaces/uniform-metric-bridge-tree/lindelof.md). A metrizable space that is separable, that satisfies the countable chain condition or that is pseudocompact is Lindelöf, which excludes the first three. Finally, the distance from a point of $Y$ is a nonconstant continuous real function, so $Y$ is not strongly connected. $\blacksquare$
