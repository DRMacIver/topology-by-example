---
name: "Ordinal sums commute with nonempty unions of systems of families"
kind: general
status: lean
lean: TopologyByExample.Miller.ordinalSum_iUnion
---
## Statement

Let $I$ be a linearly ordered set and $X=\coprod_{i\in I} X_i$ a
disjoint union. Write $E_i=\{x\in X_i:(i,x)\in E\}$ for the slice
of $E\subseteq X$ at $i$. Call $E$ *layered* if meeting component
$j$ forces $E_i=X_i$ for every $i<j$.

For a system $F=(F_i)_{i\in I}$ of families $F_i\subseteq\mathcal P(X_i)$,
its *ordinal sum* $S(F)$ consists of the layered sets $E$ with
$E_i\in F_i$ for every $i$.

Let $F^k$ for $k\in K$ be systems on these carriers, where
$K\ne\varnothing$ and each $F_i^k$ contains $\varnothing$ and $X_i$.
Then
$$S\left(\left(\bigcup_{k\in K}F_i^k\right)_{i\in I}\right)
=\bigcup_{k\in K}S(F^k).$$

## Proof

*From the individual sums.* Every set on the right is layered and
has each slice in the corresponding union, giving inclusion in
the left side.

*From the component unions.* A set on the left has at most one
slice that is neither empty nor full. Indeed, if $E_i$ is such a
slice then all earlier slices are full and all later ones are empty.
Choose $k$ with $E_i\in F_i^k$. Every other slice is allowed in
$F^k$ since both extreme sets are present. If there is no such
slice, any $k\in K$ works. $\blacksquare$
