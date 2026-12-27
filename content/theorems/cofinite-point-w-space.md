---
name: The neighbourhood game in a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: w-space
status: lean
lean: TopologyByExample.CofinitePoint.wSpace_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$
is a [$W$-space](../properties/w-space.md) if and only if $X$ is.

## Proof

At a point of $X$ the neighbourhood player can use a winning strategy
in $X$ unchanged, since $X$ is open. Conversely a winning strategy in
$E(X)$ restricts to one in $X$ by intersecting its moves with $X$.

At the extra point $p$, fix for each $y\in E(X)$ a neighbourhood $V_y$
of $p$ missing $y$ if such a neighbourhood exists, and take $V_y=E(X)$
otherwise. At each turn play the intersection of the sets $V_y$ for all
previous replies $y$, starting with the whole space. Each neighbourhood
of $p$ misses only finitely many points, and each of those points can
occur at most once. Thus the replies converge to $p$. $\blacksquare$
