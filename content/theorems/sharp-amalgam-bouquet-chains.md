---
name: Pseudocompactness and chains in sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.pseudocompact]
  - [~result.countable-chain-condition]
  - [~result.strongly-connected]
status: lean
lean: TopologyByExample.LiphamAmalgam.not_pseudocompactSpace
lean_proof: >-
  ⟨TopologyByExample.LiphamAmalgam.not_pseudocompactSpace X,
  TopologyByExample.LiphamAmalgam.not_countableChainCondition X,
  TopologyByExample.LiphamAmalgam.not_stronglyConnectedSpace X⟩
---
## Statement

If $X$ is nonempty, then the [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md) over $X$ is not [pseudocompact](../properties/pseudocompact.md), does not satisfy the [countable chain condition](../properties/countable-chain-condition.md) and is not [strongly connected](../properties/strongly-connected.md).

## Proof

The projection of the bouquet onto its model, the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md) $Y$, is a continuous surjection. All three properties pass to continuous images, so it is enough that $Y$ has none of them. It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and [not separable](../spaces/cantor-tree-metric-amalgam/separable.md), and so it is not Lindelöf. A metrizable space that is pseudocompact is compact, and one that satisfies the countable chain condition is Lindelöf. Finally, the distance from a point of $Y$ is a nonconstant continuous real function, so $Y$ is not strongly connected. $\blacksquare$
