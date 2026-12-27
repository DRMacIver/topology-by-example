---
name: Menger selection for complete sequences of covers
kind: general
concerns: {properties: [regular, menger, sigma-compact, cech-complete]}
status: lean
lean: TopologyByExample.CompleteCovers.sigmaCompact
---
## Statement

Let $X$ be a [regular](../properties/regular.md) [Menger](../properties/menger.md)
space. Suppose one can assign to each $x\in X$ a sequence of neighbourhoods $U_n(x)$
such that every ultrafilter containing some $U_n(x_n)$ for each $n$ converges in $X$.
Then $X$ is [σ-compact](../properties/sigma-compact.md).

## Proof

Suppose otherwise. For each $n$ and each $x$, choose a closed neighbourhood of $x$
inside $U_n(x)$. Since [Menger spaces are Lindelöf](menger-implies-lindelof.md),
we can keep a sequence $F_{n,0},F_{n,1},\ldots$ of these whose interiors cover $X$.
Every ultrafilter containing a member of each row still converges.

Call a closed set large if it is not σ-compact. For each large set $S$ there is
a row $r$ such that
$$
D_k=S\setminus\bigcup_{i\le k}\operatorname{int} F_{r,i}
$$
is large for every $k$. Otherwise choose $k_r$ in each row with σ-compact
remainder. The closed set
$$
K=S\cap\bigcap_r\bigcup_{i\le k_r}F_{r,i}
$$
is compact. Indeed, an ultrafilter containing it contains some $F_{r,i}$
from each row by finiteness, so converges to a point of $K$. Now $K$ and the
countably many σ-compact remainders cover $S$, a contradiction.

Build a tree of large sets rooted at $X$. For a node $S$ at level $n$, form
the sets $D_k$ as above. Choose its $k$th child $S_k=D_k\cap F_{n,j}$ large,
which is possible since the countably many such intersections cover $D_k$.
Near any point only finitely many children of $S$ can occur. In fact,
$\operatorname{int} F_{r,i}$ misses all $S_k$ with $k\ge i$.
It follows by induction that each level is locally finite. Around any point
first restrict to finitely many parents, then shrink the neighbourhood
to meet only finitely many children of each.

Let $V_{n,m}$ be the interior of the complement of all children with index
$k\ge m$ of parents at level $n$. The local bounds for the finitely many
nearby parents show that $(V_{n,m})_m$ is an increasing open cover of $X$.
By Menger selection there are bounds $b_n$ with $X=\bigcup_n V_{n,b_n}$,
since a finite selection from an increasing cover fits in one member.

Follow the branch taking child $b_n$ at each level $n$. Its sets are nested
and nonempty, so some ultrafilter contains them all. It contains a member of
each row, hence converges. The limit lies in every set on the branch by
closedness. It therefore misses every $V_{n,b_n}$, a contradiction. $\blacksquare$
