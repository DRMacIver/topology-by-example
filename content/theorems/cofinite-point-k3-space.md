---
name: 'A cofinite-point extension is a $k_3$-space iff the space is'
kind: transfer
operator: cofinite-point
rule: iff-all
property: k3-space
status: lean
lean: TopologyByExample.CofinitePoint.kThree_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md)
$E(X)=X\cup\{p\}$ is a [$k_3$-space](../properties/k3-space.md)
if and only if $X$ is.

## Proof

*Open subspaces.* Suppose $Y$ is a $k_3$-space and $X$ is open in
$Y$. Let $A\subseteq X$ meet every compact Hausdorff subspace of $X$
in a relatively closed set. For any compact Hausdorff $K\subseteq Y$,
the space $K\cap X$ is locally compact Hausdorff. The trace of $A$
is closed in every compact neighbourhood there, hence closed in
$K\cap X$. Thus $K\cap(X\setminus A)$ is open in $K$. The $k_3$
property of $Y$ makes $X\setminus A$ open. This proves one direction,
since $X$ is open in $E(X)$.

*An infinite discrete subset.* Suppose now that $X$ is a $k_3$-space.
Each infinite $B\subseteq X$ contains an infinite discrete subset.
If it meets some compact Hausdorff subspace $K$ in an infinite set,
take a sequence of [pairwise disjoint nonempty open sets](infinite-hausdorff-disjoint-open-sequence.md)
in $B\cap K$ and choose one point from each. These points form a discrete
subspace. If instead $B$ meets each compact Hausdorff subspace in a finite
set, every subset of $B$ has finite, hence closed, trace on each of them. By
the $k_3$ property every subset of $B$ is closed in $X$, so $B$ itself is
discrete.

*The extra point.* Let $A\subseteq E(X)$ meet each compact Hausdorff
subspace in a relatively closed set. Compact Hausdorff subspaces of $X$ are
also subspaces of $E(X)$, so $A\cap X$ is closed in $X$ by the $k_3$
property. If $p\in A$, the complement of $A$ is an open subset of $X$, and
$A$ is closed in $E(X)$. Otherwise, if $A$ is infinite, it contains an infinite discrete $D\subseteq X$. The space $D\cup\{p\}$ is
[compact](cofinite-point-compact.md) and Hausdorff. Indeed, points of
$D$ are isolated in this subspace, and since
[$X$ is $T_1$](k3-space-implies-t1.md), the complement of any one of
them is a neighbourhood of $p$. Every neighbourhood of $p$ omits only
finitely many points, so $p$ lies in the closure of $D$. Since $p\notin A$,
the trace of $A$ on $D\cup\{p\}$ is $D$, which is not closed there, contrary
to the hypothesis on $A$. Thus $A$ is finite, so it is
[closed in $E(X)$](cofinite-point-t1.md). $\blacksquare$
