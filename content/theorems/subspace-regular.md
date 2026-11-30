---
name: Subspaces of regular spaces are regular
kind: general
status: lean
lean: Topology.IsInducing.regularSpace
concerns:
  properties: [regular]
---
## Statement

Let $f : Y \to X$ be a map such that the open sets of $Y$ are exactly the preimages $f^{-1}(U)$ of the open sets $U$ of $X$; for instance the inclusion of a subspace. Then the closed sets of $Y$ are exactly the preimages of the closed sets of $X$, and $f$ is continuous. If $X$ is [regular](../properties/regular.md), then so is $Y$.

## Proof

Let $F \subseteq Y$ be closed and $y \notin F$. Then $F = f^{-1}(C)$ with $C$ closed in $X$, and $f(y) \notin C$. Disjoint open sets $U \ni f(y)$ and $V \supseteq C$ of $X$ give disjoint open sets $f^{-1}(U) \ni y$ and $f^{-1}(V) \supseteq F$. $\blacksquare$
