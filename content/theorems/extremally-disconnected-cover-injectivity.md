---
name: Connected coverings of extremally disconnected spaces
kind: general
concerns: {properties: [extremally-disconnected, connected, hyperconnected]}
status: lean
lean: TopologyByExample.ExtremallyDisconnectedCovers.isOpenEmbedding
---
## Statement

Let $p:E\to X$ be a local homeomorphism with
[connected](../properties/connected.md) source and
[extremally disconnected](../properties/extremally-disconnected.md)
target. Suppose that distinct points in any one fibre have disjoint
open neighbourhoods in $E$. Then $p$ is an open embedding.

In particular a surjective covering map with these source and target
conditions is a homeomorphism.

## Proof

The source is [extremally disconnected](extremally-disconnected-local-homeomorphism.md)
and connected, so it is
[hyperconnected](extremally-disconnected-connected-implies-hyperconnected.md).
There are no disjoint nonempty open sets. Thus every fibre has at most
one point, and an injective local homeomorphism is an open embedding.

For a covering map the disjoint sheets over an evenly covered
neighbourhood separate distinct points in each fibre. Surjectivity
then gives the last assertion. $\blacksquare$
