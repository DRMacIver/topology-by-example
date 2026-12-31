---
name: Countable metacompactness from the images of decreasing closed sets
kind: general
concerns: {properties: [regular, perfectly-normal, lindelof, countably-metacompact]}
status: lean
lean: TopologyByExample.RudinDiagonal.countably_metacompact
---
## Statement

Let $f:X\to Y$ be continuous, where $X$ is [regular](../properties/regular.md)
and $Y$ is [perfectly normal](../properties/perfectly-normal.md).
Suppose for every decreasing sequence $(F_n)$ of closed subsets of $X$
with empty intersection that
$$
f^{-1}\left(\bigcap_n\overline{f(F_n)}\right)
$$
is [Lindelöf](../properties/lindelof.md). Then $X$ is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Suppose $X$ is nonempty, the empty case being immediate. Given a
countable open cover, enumerate it as $(U_n)$, repeating terms if
necessary. Put $G_n=\bigcup_{k\le n}U_k$ and $F_n=X\setminus G_n$.

By regularity, every point has a closed neighbourhood contained in
some $G_n$. The displayed Lindelöf set lies in the union of countably
many such neighbourhoods. For each $n$ the complement of
$\overline{f(F_n)}$ is a countable union of closed sets by perfect
normality. Their inverse images are closed and contained in $G_n$.
Together these two families give a countable closed cover $(D_k)$ of
$X$, repeating terms if necessary, with each $D_k$ contained in some
$G_n$.

Let $C_n$ be the union of all $D_k$ with $k\le n$ and $D_k\subseteq G_n$.
These closed sets increase and cover $X$. The sets
$U_n\setminus\bigcup_{j<n} C_j$ form an open refinement. They cover
each point at its first occurrence in $(U_n)$, and a point of $C_m$
occurs only at indices $n\le m$. $\blacksquare$
