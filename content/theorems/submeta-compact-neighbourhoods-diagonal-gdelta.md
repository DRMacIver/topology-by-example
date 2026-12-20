---
name: Closed sets are $G_\delta$ under submetacompactness, compact neighbourhoods and a $G_\delta$ diagonal
kind: implication
hypotheses: [submetacompact, weakly-locally-compact, gdelta-diagonal]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.GDeltaSpace.of_submeta_diagonal
---
## Statement

Suppose $X$ is [submetacompact](../properties/submetacompact.md),
is [weakly locally compact](../properties/weakly-locally-compact.md)
and has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).
Then every closed subset of $X$ is a [$G_\delta$](../properties/gdelta-space.md).

## Proof

Use the [closed network layers](submetacompact-diagonal-closed-network.md).
For an open set $U$, take in each layer the union of all members
contained in $U$. Each such union is closed by local finiteness,
and their union is $U$ by the network property. Passing to complements
gives the conclusion. $\blacksquare$
