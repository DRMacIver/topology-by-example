---
name: 'Compact Hausdorff tests on a cofinite-point extension'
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
in $B\cap K$ and choose one point from each. If instead $B$ meets
each compact Hausdorff subspace in a
finite set, every subset of $B$ is closed in $X$ by the $k_3$ property.

*The extra point.* Let $A\subseteq E(X)$ meet each compact Hausdorff
subspace in a relatively closed set. Then $A\cap X$ is closed in $X$.
If $p\in A$, this suffices. Otherwise, if $A$ is infinite, it contains
an infinite discrete $D\subseteq X$. The space $D\cup\{p\}$ is
[compact](cofinite-point-compact.md) and Hausdorff. Indeed, points of
$D$ are isolated in this subspace, and since
[$X$ is $T_1$](k3-space-implies-t1.md), the complement of any one of
them is a neighbourhood of $p$. Yet $p$ lies in the closure of $D$,
contrary to the hypothesis on $A$. Thus $A$ is finite, so it is
[closed in $E(X)$](cofinite-point-t1.md). $\blacksquare$
