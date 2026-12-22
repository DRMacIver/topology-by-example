---
name: Pseudocompactness and chains in decorated sharp uniform metric bridge bouquets
kind: transfer
operator: decorated-sharp-uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.pseudocompact]
  - [~result.countable-chain-condition]
status: lean
lean: TopologyByExample.MetricBridge.extra_not_pseudocompactSpace
lean_proof: "⟨TopologyByExample.MetricBridge.extra_not_pseudocompactSpace (A := TopologyByExample.SequentialBridge.I) false X, TopologyByExample.MetricBridge.extra_not_countableChainCondition (A := TopologyByExample.SequentialBridge.I) false X⟩"
---
## Statement

If $X$ is nonempty, then the [decorated sharp uniform metric bridge bouquet](../operators/decorated-sharp-uniform-metric-bridge-bouquet.md) over $X$ is not
[pseudocompact](../properties/pseudocompact.md) and does not satisfy the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

The [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md) is a continuous image of the
bouquet. Indeed, the projection maps the bouquet onto its model, and folding the attached fan back onto the first copy of the
fan maps the model onto the tree. Pseudocompactness and the countable chain condition pass to continuous images, so it is enough
that the tree has neither property. The tree is [metrizable](../spaces/uniform-metric-bridge-tree/metrizable.md) and [not Lindelöf](../spaces/uniform-metric-bridge-tree/lindelof.md). A
metrizable space that is pseudocompact is compact, and one that satisfies the countable chain condition is Lindelöf.
$\blacksquare$
