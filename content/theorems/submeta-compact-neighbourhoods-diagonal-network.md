---
name: A $\sigma$-locally finite network from submetacompactness and a $G_\delta$ diagonal
kind: implication
hypotheses: [submetacompact, weakly-locally-compact, gdelta-diagonal]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.GDeltaSpace.sigmaNetwork_of_submeta_diagonal
---
## Statement

Suppose $X$ is [submetacompact](../properties/submetacompact.md),
is [weakly locally compact](../properties/weakly-locally-compact.md)
and has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Then $X$ has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

The [finite star argument](submetacompact-diagonal-closed-network.md)
gives such a network whose members are even closed. $\blacksquare$
