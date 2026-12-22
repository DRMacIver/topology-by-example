---
name: Pseudocompactness and chains in sharp countable metric bridge bouquets
kind: transfer
operator: sharp-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.pseudocompact]
  - [~result.countable-chain-condition]
status: lean
lean: TopologyByExample.MetricBridge.plain_not_pseudocompactSpace
lean_proof: "⟨TopologyByExample.MetricBridge.plain_not_pseudocompactSpace (A := ℕ) false X, TopologyByExample.MetricBridge.plain_not_countableChainCondition (A := ℕ) false X⟩"
---
## Statement

If $X$ is nonempty, then the [sharp countable metric bridge bouquet](../operators/sharp-countable-metric-bridge-bouquet.md) over $X$ is not
[pseudocompact](../properties/pseudocompact.md) and does not satisfy the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

The [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md) is a continuous image of the
bouquet. Indeed, the tree is the model of the bouquet, and the projection onto the model is a continuous
surjection. Pseudocompactness and the countable chain condition pass to continuous images, so it is enough
that the tree has neither property. The tree is [metrizable](../spaces/countable-metric-bridge-tree/metrizable.md) and [not Lindelöf](../spaces/countable-metric-bridge-tree/lindelof.md). A
metrizable space that is pseudocompact is compact, and one that satisfies the countable chain condition is Lindelöf.
$\blacksquare$
