---
name: 'Weak base indices for the isolated points of a closed set'
kind: general
concerns:
  properties: [weakly-first-countable, t1]
status: lean
lean: TopologyByExample.RadialMore.Weak.isolated_bounds
---
## Statement

Let $S$ be closed and $U$ open in a
[weakly first countable](../properties/weakly-first-countable.md)
[$T_1$](../properties/t1.md) space $X$. Write $S'$ for the set of
nonisolated points of $S$ and put $D=S'\cap U$ and
$Z=(S\cap U)\setminus S'$. There are functions
$f_z:D\to\mathbb N$ for $z\in Z$ such that whenever $g:D\to\mathbb N$,
the set $\{z\in Z:f_z\le g\}$ is closed and discrete in $U$.
Here the order on functions is pointwise.

## Proof

Take a decreasing weak base $B_n(y)$ at each $y$. For $y\in D$,
choose $f_z(y)$ so that $z\notin B_{f_z(y)}(y)$. This is possible
because $X\setminus\{z\}$ is open.

Take any subset $A$ of the indicated set. We show $U\setminus A$
is open by the weak base criterion. At $y\in D$ the set $B_{g(y)}(y)$
misses $A$ by monotonicity. At a point of $S\cap(U\setminus A)$
isolated in $S$, take a weak basic set inside an open set isolating
that point in $S$. At a point outside $S$, use its open complement.
In each case we can increase the index to stay inside $U$ as well.
Thus every subset of the indicated set is relatively closed in $U$. $\blacksquare$
