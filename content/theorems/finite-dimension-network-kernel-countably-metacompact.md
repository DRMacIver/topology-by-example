---
name: Countable metacompactness of finite-dimensional D-spaces with a σ-locally finite network
kind: implication
hypotheses: [finite-dimensional, sigma-locally-finite-network, van-douwen-d-space]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_of_dSpace
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

The D-space property in finite dimension gives
[compact point closures](finite-dimensional-compact-point-closures.md).
Apply the [point closure criterion](finite-dimension-network-countable-metacompactness.md).
$\blacksquare$
