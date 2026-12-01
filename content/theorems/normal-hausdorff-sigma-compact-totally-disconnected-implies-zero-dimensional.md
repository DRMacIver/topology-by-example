---
name: Normal Hausdorff sigma-compact totally disconnected spaces are zero-dimensional
kind: implication
hypotheses: [normal, t2, sigma-compact, totally-disconnected]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
---
## Statement

Every [normal](../properties/normal.md), [Hausdorff](../properties/t2.md),
[σ-compact](../properties/sigma-compact.md),
[totally disconnected](../properties/totally-disconnected.md) space is
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

Write $X=\bigcup_{n\in\mathbb N}K_n$ with each $K_n$ compact.
Every $K_n$ is a compact Hausdorff totally disconnected space, so it has a
[basis of clopen sets](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md). In such a space disjoint closed sets can be separated by
a clopen set: cover one of them by clopen neighbourhoods avoiding the other,
and take a finite subcover.

*Extending disjoint closed sets.* Let $A,B\subseteq X$ be closed and disjoint.
Choose a clopen set $C\subseteq K_n$ containing $A\cap K_n$ and avoiding
$B\cap K_n$. The sets
$$A\cup C,\qquad B\cup(K_n\setminus C)$$
are closed in $X$ and disjoint. Normality supplies open neighbourhoods with
disjoint closures: separate the two closed sets by disjoint open sets, then
shrink each neighbourhood so that its closure lies in the corresponding open
set. Their closures $A',B'$ are disjoint closed sets whose interiors contain
$A,B$ respectively and together contain $K_n$.

*Clopen separation.* Starting from any disjoint closed $A_0,B_0$, perform this
extension at step $n$ using $K_n$. Then
$$U=\bigcup_n\operatorname{int}A_n,\qquad V=\bigcup_n\operatorname{int}B_n$$
are disjoint open sets: an intersection point would lie in $A_k\cap B_k$
for a sufficiently large common index $k$. Their union contains every $K_n$,
so they cover $X$. Thus $U$ is clopen, contains $A_0$, and avoids $B_0$.

For $x$ in an open set $W$, apply this separation to the closed sets $\{x\}$
and $X\setminus W$. It gives a clopen $U$ with $x\in U\subseteq W$,
as required. $\blacksquare$
