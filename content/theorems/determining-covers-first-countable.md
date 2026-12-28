---
name: 'First countability from a determining cover of an $A$-space'
kind: general
concerns: {properties: [regular, t1, first-countable]}
status: lean
lean: TopologyByExample.DeterminingCover.Cover.iff_first
---
## Statement

Suppose a [regular](../properties/regular.md) [$T_1$](../properties/t1.md)
space $X$ has a [point-countable determining cover](determining-covers-points.md)
by [first countable](../properties/first-countable.md) subspaces.
Then $X$ is an [$A$-space](determining-covers-finite.md) if and only
if it is first countable.

## Proof

*The $A$-space condition gives first countability.* Fix $x\in X$.
In each member of the cover, singletons are countable intersections
of open sets by first countability and $T_1$. By the
[finite local cover theorem](determining-covers-finite.md) choose
members $P_1,\ldots,P_k$ containing $x$ whose union contains an
open neighbourhood $W$ of $x$.

For each $i$ take open neighbourhoods $U_{i,n}$ of $x$ in $X$ whose
traces on $P_i$ form a local base there. Given a neighbourhood
$V$ of $x$, choose $n_i$ with $P_i\cap U_{i,n_i}\subseteq V$
for each $i$. Then
$$
  W\cap\bigcap_{i=1}^k U_{i,n_i}\subseteq V.
$$
There are only countably many such choices, giving a local base.

*First countability gives the $A$-space condition.* Let
$x\in\overline{A_n\setminus\{x\}}$ for all $n$. For a decreasing
open local base $(U_n)$ at $x$, choose
$y_n\in U_n\cap (A_n\setminus\{x\})$. The singletons $\{y_n\}$
are closed. Their union misses the limit $x$ and is therefore
not closed. $\blacksquare$
