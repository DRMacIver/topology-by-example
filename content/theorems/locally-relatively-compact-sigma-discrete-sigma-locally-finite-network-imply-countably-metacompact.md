---
name: Countable metacompactness from local relative compactness and a network
kind: implication
hypotheses: [locally-relatively-compact, sigma-discrete, sigma-locally-finite-network]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countablyMetacompact_of_locallyRelativelyCompact
---
## Statement

A [locally relatively compact](../properties/locally-relatively-compact.md),
[σ-discrete](../properties/sigma-discrete.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Each point has a closed compact neighbourhood. Its singleton closure
is a closed subset of this compact set and hence is compact. Apply
the [point closure criterion](sigma-discrete-network-countable-metacompactness-criterion.md).
$\blacksquare$
