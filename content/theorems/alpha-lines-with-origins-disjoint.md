---
name: 'Disjoint inputs on a family of lines with common limits'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, countable]
status: lean
lean: TopologyByExample.Alpha.OriginLines.half_iff
---
## Statement

For a point $x$ of a countable space $X$, the
[family of lines $Y_x$](alpha-lines-with-origins.md) has
[$\alpha_{1.5}$](../properties/alpha-1-5.md) if and only if the
[$\alpha_1$](../properties/alpha-1.md) selection requirement holds
at $x$ in $X$.

## Proof

*From $x$ to the family of lines.* If the requirement holds at $x$,
then $Y_x$ has
[$\alpha_1$](alpha-lines-with-origins.md), which
[implies $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md).

*From the family of lines to $x$.* Suppose $Y_x$ has
$\alpha_{1.5}$. Given countably
infinite $S_n\to x$, fix an injection $i:X\to\mathbb N$ and put
$$
D_n=\bigcup_{j\le n}S_j,\qquad
T_n=\left\{\left(b,\frac{1}{i(b)+n+1}\right): b\in D_n\right\}.
$$
The $T_n$ are pairwise disjoint because a fixed line receives
different heights for different $n$. Each $D_n$ belongs to
$\mathcal I_x$. Thus in every nonempty open set a common interval
about zero occurs on all but finitely many lines indexed by $D_n$.
All but finitely many of the displayed heights lie in that interval.
Hence each $T_n$ converges to every point of $Y_x$.

At one fixed point take an $\alpha_{1.5}$ selection $H$. Its
[set of indices](alpha-lines-with-origins.md) converges to $x$.
For each $j$ choose $n\ge j$ such that $T_n\setminus H$ is finite.
The set of indices of $H$ then contains all but finitely many points
of $S_j$. It is infinite and contained in $\bigcup_j S_j$, as
required. $\blacksquare$
