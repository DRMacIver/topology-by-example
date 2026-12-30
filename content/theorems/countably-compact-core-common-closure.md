---
name: 'A $T_1$ space is countably metacompact if the common closure condition holds off a countably compact subset'
kind: general
concerns:
  properties: [countably-metacompact, countably-compact, t1, second-countable, gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.Tails.covers
---
## Statement

Let $X$ be [$T_1$](../properties/t1.md) and $f:X\to Y$ a
continuous map with countable fibres into a
[second-countable](../properties/second-countable.md)
[$G_\delta$ space](../properties/gdelta-space.md).
Suppose $X=K\cup j[P]$ where the subspace $K$ is
[countably compact](../properties/countably-compact.md)
and $j:P\to X$ is continuous. If $f\circ j$ is injective and
satisfies the [common closure condition](common-closure-countable-intersections.md),
then $X$ is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Take decreasing closed subsets $F_n$ of $X$ with empty
intersection. Their open complements cover $K$, so some $F_m$
misses $K$. Then $F_n\subseteq j[P]$ for every $n\ge m$.
Put $B_n=j^{-1}[F_n]$. These closed sets have empty
intersection, so the [common closure condition](common-closure-countable-intersections.md)
gives countability of
$\bigcap_n\overline{(f\circ j)[B_n]}$.

For $n\ge m$ we have $(f\circ j)[B_n]=f[F_n]$. Since the
sequences of closures are decreasing, the intersection is
$\bigcap_n\overline{f[F_n]}$. Apply the
[decreasing image test](decreasing-images-countably-metacompact.md).
$\blacksquare$
