---
name: Infinitely many components force unbounded finite boundary sizes
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.infinite_components_unbounded_boundaries
references:
- source: nadler-continuum-theory
  locator: 10.13, pp. 170–171 (finite order and component number)
---
## Statement

Let $X$ be a connected locally connected $T_1$ space, and suppose
$X\setminus\{p\}$ has infinitely many components. For every
$n\in\mathbb N$, there is an open neighbourhood $U$ of $p$ such that
every open $V$ with $p\in V\subseteq U$ has at least $n+1$ boundary points.

## Proof

Choose $n+1$ distinct components $C_i$ of the puncture and one point
$x_i\in C_i$ from each. Put $U=X\setminus\{x_0,\ldots,x_n\}$.
This is open and contains $p$.

Every $C_i$ has $p$ in its closure. Indeed, it is open by local
connectedness and closed relative to the puncture; if its closure did
not contain $p$, it would be a nonempty proper clopen subset of $X$.
Thus any open neighbourhood $V$ of $p$ meets $C_i$. If $V\subseteq U$,
then $x_i\notin V$, so $V\cap C_i$ is a nonempty proper subset of the
connected space $C_i$. Its relative boundary is nonempty. Each relative
boundary point belongs to $C_i\cap\partial V$. The components are
disjoint, so choosing one point from each gives $n+1$ distinct boundary
points of $V$. $\blacksquare$
