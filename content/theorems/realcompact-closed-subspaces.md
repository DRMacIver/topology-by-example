---
name: Closed subspaces of realcompact spaces are realcompact
kind: general
status: lean
lean: TopologyByExample.IsClosed.realcompactSpace
references:
- source: gillman-jerison
  locator: Theorem 8.10
concerns:
  properties:
  - realcompact
---
## Statement

Every closed subspace of a [realcompact](../properties/realcompact.md) space is
realcompact.

## Proof

Let $F$ be a closed subspace of a realcompact space $X$. By definition, there
is a closed embedding $j : X \to \mathbb{R}^J$ for some index set $J$. Because
$F$ is closed in $X$ and $j$ is a homeomorphism onto the closed subset
$j(X) \subseteq \mathbb{R}^J$, the restriction $j|_F : F \to \mathbb{R}^J$ is a
homeomorphism onto $j(F)$, which is closed in $j(X)$ and hence closed in
$\mathbb{R}^J$. Thus $F$ is realcompact. $\blacksquare$
