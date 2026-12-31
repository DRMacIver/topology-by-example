---
name: Countable metacompactness of finite-dimensional R₀ spaces with a σ-locally finite network
kind: implication
hypotheses: [finite-dimensional, sigma-locally-finite-network, r0]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countablyMetacompact_of_r0
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [countably metacompact](../properties/countably-metacompact.md).

## Proof

In an $R_0$ space the points of a singleton closure are topologically
indistinguishable. Each such closure is therefore compact. Apply the
[point closure criterion](finite-dimension-network-countable-metacompactness.md).
$\blacksquare$
