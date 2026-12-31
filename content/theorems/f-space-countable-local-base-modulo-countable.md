---
name: 'Continuous functions on an F-space are nearly constant at a point with a countable local base modulo countable sets'
kind: general
concerns:
  properties: [f-space, countable-sets-closed, first-countable]
status: lean
lean: TopologyByExample.FSpaceDeletion.near_constant_and_constant
---
## Statement

Suppose $x$ in an [F-space](../properties/f-space.md) $X$ has
neighbourhoods $B_n$ for $n\in\mathbb N$ such that for each
neighbourhood $U$ of $x$ some $B_n\setminus U$ is countable.
Let $f:X\to\mathbb R$ be continuous. Then $x$ has a neighbourhood in
which $f$ takes the value $f(x)$ at all but countably many points. If
[all countable sets are closed](../properties/countable-sets-closed.md),
$f$ is constant on a neighbourhood of $x$.

## Proof

Write $g=|f-f(x)|$. If the first assertion fails, then
$B_n\cap g^{-1}((0,b))$ is uncountable for every $n$ and every
$b>0$. Otherwise intersect $B_n$ with $\{g<b\}$.

Choose $1=r_0>r_1>\cdots>0$ recursively so that
$$
B_{\lfloor k/2\rfloor}\cap g^{-1}((r_{k+1},r_k))
$$
is uncountable for every $k$. This is possible because $(0,r_k)$ is
a countable union of open intervals with right endpoint $r_k$ and
positive left endpoint.

Take the union of the intervals for even $k$, and separately the
union for odd $k$. Their inverse images are disjoint cozero sets,
since open subsets of $\mathbb R$ are cozero sets. Each meets every
$B_n$ uncountably and therefore meets every neighbourhood of $x$.
The F-space property rules out this common closure point.

If countable sets are closed, remove the exceptional points where
$f$ differs from $f(x)$ to get the second assertion. $\blacksquare$
