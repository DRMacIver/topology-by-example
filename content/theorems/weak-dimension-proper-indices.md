---
name: Compatible indices from proper maps to weakly infinite-dimensional spaces
kind: general
concerns:
  properties: [paracompact, normal, weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.HasCompatibleIndices.of_proper_weaklyInfiniteDimensional
---
## Statement

Suppose $X$ is normal and paracompact and $p:X\to Y$ is a continuous
closed map with compact fibres. If $Y$ is
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md),
then $X$ [admits compatible indices](weak-dimension-compatible-indices.md).

## Proof

The image $p(X)$ is [paracompact](proper-image-paracompact.md).
It is [weakly infinite-dimensional](closed-subspace-weakly-infinite-dimensional.md)
as a closed subspace of $Y$, hence it
[admits compatible indices](weak-dimension-compatible-indices.md).
The same holds on $X$ by [pullback along the proper map](proper-compatible-indices.md)
onto $p(X)$. $\blacksquare$
