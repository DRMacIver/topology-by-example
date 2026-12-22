---
name: A closedness criterion for well-filtered spaces with locally closed points
kind: general
concerns:
  properties: [k2-space, well-filtered, t-d]
status: lean
lean: TopologyByExample.CompactRadialLayers.closed_of_wellFiltered_td
---
## Statement

Let $X$ be [compactly generated](../properties/k2-space.md),
[well-filtered](../properties/well-filtered.md) and
[$T_D$](../properties/t-d.md). A subset $A$ is closed if it satisfies
these conditions.

1. $A$ is sequentially closed.
2. $A\cap C$ is compact for every compact subset $C$ of $X$.
3. Every sequence in $A$ has a subsequence all of whose cluster points in $X$ lie in $A$.

## Proof

Let $f:K\to X$ be continuous with $K$ compact Hausdorff and
$t\in\overline{f^{-1}(A)}$. Choose a minimal closed $D\subseteq X$
such that for every closed neighbourhood $N$ of $t$ the set
$$B_N=A\cap f(N)\cap D$$
is nonempty. Indeed $X$ qualifies, and the intersection of a
descending chain qualifies by compactness of $A\cap f(N)$ for each
$N$. Thus Zorn's lemma applies.

Since $t$ has a basis of closed neighbourhoods, $f(t)\in D$.
For each open $U$ meeting $D$, minimality applied to $D\setminus U$
gives some $B_N\subseteq U$.

Each $B_N$ is compact. The saturations of these sets are compact
saturated sets forming a filtered family under inclusion. All meet
$D$, so well-filteredness gives a point $z$ of $D$ in every saturation.
It belongs to every open set meeting $D$, since any such set contains
some $B_N$ and hence its saturation. Thus $D=\overline{\{z\}}$.

Local closedness gives an open $U$ with $U\cap D=\{z\}$. It contains
some $B_N$, forcing $z\in A$. The constant sequence at $z$ converges
to $f(t)$, so $f(t)\in A$. Compact generation gives closedness. $\blacksquare$
