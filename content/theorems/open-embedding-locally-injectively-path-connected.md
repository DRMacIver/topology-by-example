---
name: Local injective path connectedness is inherited along open embeddings
kind: general
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding
concerns:
  properties: [locally-injectively-path-connected]
---
## Statement

Let $f:X\to Y$ be an open embedding. If $Y$ is
[locally injectively path connected](../properties/locally-injectively-path-connected.md), then $X$ is
locally injectively path connected.

## Proof

Let $x\in U$, where $U$ is open in $X$. The image $f(U)$ is open in $Y$,
so it contains an open injectively path connected set $V$ containing $f(x)$. The set
$f^{-1}(V)$ is open in $X$, contains $x$, and lies in $U$. The restriction of
$f$ is a homeomorphism from $f^{-1}(V)$ onto $V$, so $f^{-1}(V)$ is injectively
path connected. These sets form the required neighbourhood bases. $\blacksquare$
