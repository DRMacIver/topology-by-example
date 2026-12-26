---
name: Compact Hausdorff tests in a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: k3-space
status: lean
lean: TopologyByExample.CofinitePoint.kThree_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
a [$k_3$-space](../properties/k3-space.md) if and only if $X$ is.

## Proof

Call a set *test-closed* if its intersection with each compact Hausdorff
subspace is closed in that subspace. Write $p$ for the new point.

*From $X$ to $E(X)$.* First, in a $k_3$-space every infinite set $S$
contains an infinite discrete subset. If $S$ meets some compact Hausdorff
subspace in an infinite set, take an infinite discrete subset of that
intersection. Indeed, in any infinite Hausdorff space one can choose
infinitely many pairwise disjoint nonempty open sets. When there are
infinitely many isolated points, take their singletons. If there are only
finitely many isolated points, start with an infinite open set avoiding
them and repeatedly split off a nonempty open set, keeping a disjoint
nonempty open set for the next step. One point from each set suffices.
If every test meets $S$ in a finite set, then every subset of $S$ is
test-closed, hence closed. Thus $S$ itself is discrete in this case.

Now let $X$ be a $k_3$-space and let $A$ be test-closed in $E(X)$.
Its trace on $X$ is closed. If $p\in A$ this suffices. Otherwise, if
$A$ were infinite, it would contain an infinite discrete set $D$.
The subspace $D\cup\{p\}$ is [compact](cofinite-point-compact.md).
It is also Hausdorff. Indeed, singletons in $X$ are test-closed and
hence closed, so the extension is [$T_1$](cofinite-point-t1.md),
and each point of $D$ is isolated in this subspace.
Yet the trace $D$ is not closed there, a contradiction. Thus $A$ is
finite and closed.

*From $E(X)$ to $X$.* Suppose $A$ is test-closed in $X$. We claim
$A\cup\{p\}$ is test-closed in $E(X)$. Tests missing $p$ lie in $X$.
In a Hausdorff test containing $p$, any other point has a finite open
neighbourhood, obtained by separating it from $p$. It is therefore
isolated, so every subset containing $p$ is relatively closed.
If $E(X)$ is a $k_3$-space, then $A\cup\{p\}$ is closed, giving
closedness of $A$ in $X$. $\blacksquare$
