---
name: 'A $T_1$ space is countably metacompact if decreasing closed sets with empty intersection have images with countably many common closure points'
kind: general
concerns:
  properties: [countably-metacompact, t1, gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.Tails.countably_metacompact
---
## Statement

Let $f:X\to Y$ be a continuous map with countable fibres, where
$X$ is [$T_1$](../properties/t1.md) and $Y$ is a
[$G_\delta$ space](../properties/gdelta-space.md). Suppose that
whenever $F_n$ are decreasing closed subsets of $X$ with
empty intersection, the set
$$
\bigcap_n\overline{f[F_n]}
$$
is countable. Then $X$ is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Given a countable open cover $(U_i)$ of $X$, put
$G_n=\bigcup_{i\le n}U_i$ and $F_n=X\setminus G_n$.
The sets $W_n=Y\setminus\overline{f[F_n]}$ are open, so write
$W_n=\bigcup_k A_{nk}$ with each $A_{nk}$ closed. Their
preimages lie in $G_n$. The set of points $E$ missed by all
these preimages is countable by hypothesis and countability
of the fibres.

Number $E$ injectively by natural numbers. Let $C_n$ be the
union of the preimages of $A_{ik}$ for $i,k\le n$ together with
the members of $E\cap G_n$ numbered at most $n$. This gives
an increasing closed cover with $C_n\subseteq G_n$.

Take the open refinement $U_i\setminus\bigcup_{j<i}C_j$.
It covers each point at its first occurrence in the original
cover. Once a point lies in $C_n$ it belongs to no later member
of the refinement. $\blacksquare$
