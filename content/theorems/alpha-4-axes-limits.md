---
name: 'Selections on the union of the matrix axes'
kind: general
concerns:
  properties: [alpha-4, strongly-frechet-urysohn, countable-strong-fan-tightness]
  operators: [countable-power]
status: lean
lean: TopologyByExample.Alpha.Axes.select
---
## Statement

Take [supports with the three stated properties](alpha-4-axes-supports.md)
and retain the notation $D,o,R_n,P_{aj}$ and $\langle a,t\rangle$.
For each $b\in\mathbb N$ give $D$ a topology as follows.

* A *test* on side $b$ is a row-finite subset of $D$ meeting each
  $P_{aj}$ with $a\ge b$ finitely.
* A set is *admissible* if it meets each test finitely.
* Isolate all points except $o$. A set containing $o$ is open exactly when
  it contains all but finitely many points of each admissible set.

Write $X_b$ for this space. In $\prod_b X_b$ let $X$ be the subspace
of points with at most one coordinate different from $o$.
Write $x(k,b)$ for the $b$th coordinate of the $k$th term of
$x\in X^{\mathbb N}$.

Given $x,s_{nm}\in X^{\mathbb N}$ with
$x\in\overline{\{s_{nm}:m\in\mathbb N\}}$ for every $n$, we can
choose $y_r=s_{n_r m_r}$ with $n_r$ strictly increasing so that at
each coordinate $(k,b)$ one of the following holds.

1. $y_r(k,b)\to x(k,b)$.
2. $y_r(k,b)\ne o$ for all sufficiently large $r$, and for each $a\ge b$
   \[
    y_{\langle a,t\rangle}(k,b)\longrightarrow x(k,b)
    \qquad (t\to\infty).
   \]

## Proof

The neighbourhood condition defines a topology since it is preserved
by enlargement and finite intersections. Every row and every support
of height at least $b$ is admissible on side $b$. Every support of
smaller height is a test there, by the finite intersections of
distinct supports.

Each request in the [selection property](alpha-4-axes-supports.md)
specifies a neighbourhood of $x(k,b)$. Away from $o$ it prescribes
equality. At $o$ it excludes a singleton or a lower support, except
for $o$ itself. Thus for each $n$ the closure hypothesis supplies
a candidate meeting any finite list of requests.

Use the selection property to choose $y_r$. If $x(k,b)\ne o$ then
eventual satisfaction of the singleton requests gives convergence by
eventual equality. If $x(k,b)=o$ these requests imply that every finite
set missing $o$ is eventually avoided. Thus eventual membership in
any one admissible set gives convergence at that coordinate.

The first alternative in the selection property gives exactly this,
since finite sets are admissible as well. In the other alternative
the values are eventually nonzero and for fixed $a\ge b$ the values
indexed by $\langle a,t\rangle$ eventually lie in the admissible
support $P_{aj}$. As $t\to\infty$ these indices tend to infinity,
so the same argument applies on this block. $\blacksquare$
