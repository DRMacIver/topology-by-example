---
name: 'The neighbourhood game over a compact scattered space'
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.compact, ~arg1.scattered, ~arg2.metrizable, result.w-space]
status: lean
lean: TopologyByExample.OrdinalFunction.game_transfer
---
## Statement

If $K$ is [compact](../properties/compact.md) and
[scattered](../properties/scattered.md) and $Y$ is
[metrizable](../properties/metrizable.md), then the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(K,Y)$ is a [$W$-space](../properties/w-space.md).

## Proof

*Finite tests for closed sets.* Starting with $K_0=K$, remove the
isolated points of $K_\xi$ to obtain $K_{\xi+1}$ and take intersections
at limit ordinals. Each $K_\xi$ is closed. Every nonempty stage loses
a point by scatteredness, so some stage is empty.

For a nonempty closed $C\subseteq K$, let $r(C)$ be the last $\xi$
with $C\cap K_\xi\ne\varnothing$. Such a last stage exists since
compactness prevents the first empty intersection from occurring
at a limit. The set $P(C)=C\cap K_{r(C)}$ is compact and consists of
isolated points of $K_{r(C)}$, so is finite. Any nonempty closed
$D\subseteq C$ missing $P(C)$ satisfies $r(D)<r(C)$.

*The strategy at $f$.* Fix a compatible metric $d$ on $Y$ and put
$\varepsilon_j=1/(j+1)$. At round $n$ the earlier replies are
$g_0,\ldots,g_{n-1}$. For each $j\le n$ and each
$L\subseteq\{0,\ldots,n-1\}$ form the closed set
$$
C(j,L)=\bigcap_{i\in L}\{x\in K:d(g_i(x),f(x))\ge\varepsilon_j\},
$$
with $C(j,\varnothing)=K$. Whenever $C(j,L)$ is nonempty, require
$d(g_n(x),f(x))<\varepsilon_j$ at every $x\in P(C(j,L))$.
The finitely many requirements give an open neighbourhood of $f$.

*Convergence.* Fix $x\in K$ and $j$. Among all finite
$L\subseteq\mathbb N$ with $x\in C(j,L)$ choose one minimising
$r(C(j,L))$. At every round $n\ge j$ later than every index of
$L$, the set $C(j,L\cup\{n\})$ misses $P(C(j,L))$. It cannot contain
$x$, since its rank would then be smaller. Thus
$d(g_n(x),f(x))<\varepsilon_j$ eventually. This gives pointwise
convergence to $f$. $\blacksquare$
