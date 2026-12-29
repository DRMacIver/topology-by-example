---
name: Submetacompactness on discrete layers
kind: implication
hypotheses: [sigma-discrete, sigma-locally-finite-network, countably-metacompact]
conclusion: submetacompact
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.submetacompact_of_countablyMetacompact
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [submetacompact](../properties/submetacompact.md) whenever it is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Write the space as the union of discrete subspaces $D_i$ and the network as
the union of locally finite families $\mathcal B_j$. For each pair $i,j$
intersect the members of $\mathcal B_j$ with $D_i$, retain the singleton
intersections and take their closures. This gives a locally finite family of
closed sets, and [each is compact](sigma-discrete-countably-metacompact-compact-point-closures.md).

Every $x\in D_i$ has a neighbourhood meeting $D_i$ only at $x$. Some
network member through $x$ lies in that neighbourhood. Thus the countably
many families cover the space, so the [compact cover criterion](locally-finite-compact-closed-layers.md)
applies. $\blacksquare$
