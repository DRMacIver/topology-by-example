---
name: Light maps into spaces of dimension at most one with Gδ points
kind: general
concerns:
  properties: [dim-at-most-one, gdelta-points, compact, t2, second-countable, totally-disconnected]
status: lean
lean: TopologyByExample.MonotoneLight.dimAtMostOne_of_light_gdelta
---
## Statement

Let $f\colon Y\to X$ be continuous with
[totally disconnected](../properties/totally-disconnected.md) fibres.
Suppose $Y$ is compact, second countable and Hausdorff.
If [$\dim X\le 1$](../properties/dim-at-most-one.md) and $X$ has
[$G_\delta$ points](../properties/gdelta-points.md), then $\dim Y\le 1$.

## Proof

The space $X$ is [$T_1$](gdelta-points-implies-t1.md). For a closed
set $B\subseteq X$ use its [contact set](light-contact-density.md)
$P(B)$. Given an open $W\subseteq Y$, put
$$
V(W)= X\setminus\overline{f(Y\setminus W)}.
$$
If $P(B)\subseteq W$, then $B\subseteq V(W)$. Indeed the closed sets
$\overline{f^{-1}(U)}$ for open $U\supseteq B$ have intersection missing
the compact set $Y\setminus W$. Finitely many suffice. Intersect the
corresponding open sets $U$ to get an open neighbourhood of $B$ whose
inverse image is contained in $W$.

Fix a finite open cover $(U_i)$ of $Y$. For every compact totally
disconnected $K\subseteq Y$ there are disjoint open sets $O_i\subseteq U_i$
covering $K$. Use a clopen partition on $K$ and disjoint open thickenings
as in the [Hausdorff dimension bound](light-map-dimension-bound.md).
Shrink the $O_i$ to finite unions of members of a fixed countable base,
still covering $K$, by compactness. Thus a single sequence of disjoint
families $(O_{ni})_i$ suffices for all $K$. We can repeat families, and
the empty sets give a family for $K=\varnothing$.

Put $W_n=\bigcup_i O_{ni}$ and $V_n=V(W_n)$. The $V_n$ cover $X$,
since each [contact set of a singleton](light-contact-gdelta.md) is
compact totally disconnected. We claim a finite initial segment covers.
Indeed put $B_n=X\setminus\bigcup_{j<n}V_j$. Then
$D=\bigcap_n P(B_n)$ is compact and
[totally disconnected](light-contact-decreasing.md). Hence $D\subseteq W_k$
for some $k$. Since $P(B_n)$ are decreasing and closed, by compactness
$P(B_n)\subseteq W_k$ for some $n>k$. Now $B_n\subseteq V_k$,
so $B_n=\varnothing$.

Shrink $V_0,\ldots,V_{n-1}$ to an open cover $(V'_j)$ of multiplicity
at most two. The sets
$$
T_i=\bigcup_{j<n} \bigl(f^{-1}(V'_j)\cap O_{ji}\bigr)
$$
are open, lie in $U_i$ and cover $Y$, since $f^{-1}(V'_j)\subseteq W_j$.
At each point at most two indices $j$ contribute, each to at most one
$T_i$. This proves the dimension bound. $\blacksquare$
