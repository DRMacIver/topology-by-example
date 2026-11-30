---
name: Subspaces of perfectly normal spaces are perfectly normal
kind: general
status: lean
lean: Topology.IsInducing.perfectlyNormalSpace
concerns:
  properties: [perfectly-normal]
---
## Statement

Let $f : Y \to X$ be a map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$; for instance the inclusion of a subspace. Then the closed sets of $Y$ are exactly the preimages of the closed sets of $X$, and $f$ is continuous. If $X$ is [perfectly normal](../properties/perfectly-normal.md), then so is $Y$.

## Proof

*Normal.* The space $X$ is [completely normal](perfectly-normal-implies-completely-normal.md), so $Y$ is completely normal, by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md), and hence [normal](completely-normal-implies-normal.md).

*Closed sets are $G_\delta$.* A closed set of $Y$ is $f^{-1}(C)$ with $C$ closed in $X$. Writing $C = \bigcap_n W_n$ with each $W_n$ open, $f^{-1}(C) = \bigcap_n f^{-1}(W_n)$ is a countable intersection of open sets. $\blacksquare$
