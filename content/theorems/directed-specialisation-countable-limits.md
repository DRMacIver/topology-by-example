---
name: A curve converging to the closure of a countable set
kind: general
concerns: {properties: [separable, hyperconnected, countable]}
status: lean
lean: TopologyByExample.DirectedSpecialization.exists_curve_of_countable
---
## Statement

Suppose $X$ is nonempty and the specialisation preorder
$p\leq q$ defined by $p\in\overline{\{q\}}$ is upward directed.
Thus any two points have a common upper bound.
For each [countable](../properties/countable.md) subset $D$ of $X$
there is a continuous curve $g:\mathbb R\to X$ converging to
every point of $\overline D$ as its argument tends to $+\infty$.

## Proof

Take a sequence $d_0,d_1,\ldots$ whose range contains $D$.
Choose $p_0=d_0$, and inductively take $p_{n+1}$ above both
$p_n$ and $d_{n+1}$. Join $p_n$ to $p_{n+1}$ within this pair
by staying at $p_{n+1}$ at all strictly positive times.
This is continuous at time zero because every neighbourhood
of $p_n$ contains $p_{n+1}$.

[Concatenate the paths](path-sequence-limit.md) on successive
unit intervals. Any open neighbourhood of a point of $\overline D$
contains some $d_n$. It therefore contains $p_n$ and every
subsequent $p_m$, and hence every path from the $n$th onwards.
This proves the simultaneous convergence. $\blacksquare$
