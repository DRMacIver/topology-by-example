---
name: Radial closedness from a countable closed discrete cover
kind: general
concerns: {properties: [countable-sets-closed, pseudoradial]}
status: lean
lean: TopologyByExample.chainClosed_of_countable_closed_cover
---
## Statement

Suppose [countable subsets of $X$ are closed](../properties/countable-sets-closed.md)
and $X$ is covered by a sequence of closed discrete subsets $D_n$.
Then every subset of $X$ is [radially closed](../properties/pseudoradial.md).

## Proof

Suppose a transfinite sequence $(x_i)$ in $A\subseteq X$ converges
to a point outside $A$. For each $n$, the set $A\cap D_n$ is closed
because $D_n$ is closed and discrete. Choose an index $b_n$ such that
$x_i\notin A\cap D_n$ for all $i\ge b_n$.

The countable set $\{x_{b_n}:n\in\mathbb N\}$ is closed and misses
the limit. Thus for some index $i$ the entire tail starting at $i$
misses this set. In particular $i>b_n$ for every $n$. But $x_i$ must
belong to some $D_n$, a contradiction. $\blacksquare$
