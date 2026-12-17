---
name: Total path disconnectedness under countable closed covers
kind: general
status: lean
lean: TopologyByExample.pathless_of_countable_closed_cover
concerns:
  properties: [t2, totally-path-disconnected]
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space covered by a sequence
of closed subspaces $K_n$. If each $K_n$ is
[totally path disconnected](../properties/totally-path-disconnected.md),
then so is $X$.

## Proof

Let $P$ be the image of a path $\gamma\colon[0,1]\to X$. The map onto $P$
is a closed surjection by compactness and the Hausdorff property, so
it is a quotient map. For any open $U\subseteq P$, the inverse image
of each path component of $U$ is a union of path components of
$\gamma^{-1}(U)$. These are open in $[0,1]$. Hence the path components
of $U$ are open in $P$.

The nonempty compact Hausdorff space $P$ is a
[Baire space](regular-weakly-locally-compact-implies-baire.md).
Some closed set $K_n\cap P$ therefore has nonempty interior in $P$.
Each path component of that interior is a singleton since it lies in
$K_n$. Thus $P$ has an isolated point. As $P$ is connected, it is
[a singleton](connected-t1-has-isolated-point-implies-subsingleton.md).
$\blacksquare$
