---
name: Local arc connectedness is inherited along open embeddings
kind: general
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding
concerns:
  properties: [locally-arc-connected]
---
## Statement

Let $f:X\to Y$ be an open embedding. If $Y$ is
[locally arc connected](../properties/locally-arc-connected.md), then $X$ is
locally arc connected.

## Proof

Let $x\in U$, where $U$ is open in $X$. The image $f(U)$ is open in $Y$,
so it contains an open arc-connected set $V$ containing $f(x)$. The set
$f^{-1}(V)$ is open in $X$, contains $x$, and lies in $U$. The restriction of
$f$ is a homeomorphism from $f^{-1}(V)$ onto $V$, so $f^{-1}(V)$ is arc
connected. These sets form the required neighbourhood bases. $\blacksquare$
