---
name: Countable metacompactness from locally compact closures and a network in finite dimension
kind: implication
hypotheses: [finite-dimensional, sigma-locally-finite-network, locally-relatively-compact]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_of_locallyRelativelyCompact
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[locally relatively compact](../properties/locally-relatively-compact.md)
space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Every point has a closed compact neighbourhood. The closure of the
singleton is a closed subset of this neighbourhood and hence compact.
Apply the [point closure criterion](finite-dimension-network-countable-metacompactness.md).
$\blacksquare$
