---
name: Sequentiality on separable totally separated domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.totally-separated, ~arg1.separable, ~arg2.first-countable, ~arg2.t2, ~result.sequential, result.frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_sequential_of_separable
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md)
and [separable](../properties/separable.md), and $Y$
[first countable](../properties/first-countable.md) and
[Hausdorff](../properties/t2.md). If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [sequential](../properties/sequential.md), then it is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

In particular this holds for Boolean functions on a separable
[zero-dimensional](../properties/zero-dimensional.md) Hausdorff space,
since its clopen neighbourhoods separate distinct points.

## Proof

For countable $X$ the [function space is first countable](pointwise-function-space-first-countable.md).
If $Y$ has at most one point, so does the function space. Suppose then
that $X$ is uncountable and $Y$ has at least two points.

Take a dense sequence $(d_i)$ in $X$ and a point $p$ outside its range.
For each $i$ choose a clopen set $V_i$ containing $p$ and missing $d_i$.
The decreasing clopens $U_n=\bigcap_{i\le n}V_i$ have nonempty
intersection disjoint from the dense sequence, so their intersection
is not open.

The map
$$
j\colon C_p(X,Y)\longrightarrow Y^{\mathbb N},\qquad
j(g)=(g(d_i))_i
$$
is continuous, and it is injective since maps into a Hausdorff space
agree everywhere if they agree on a dense set.

For $A\subseteq C_p(X,Y)$ let $S$ be the set of limits of sequences
from $A$. Suppose $g_n\in S$ and $g_n\to f$. Choose a decreasing
open neighbourhood base $(O_n)$ at $j(f)$ in the first countable
product $Y^{\mathbb N}$. Passing to a subsequence, arrange that
$j(g_n)\in O_n$. For each $n$ take a sequence $u_{n,m}$ in $A$
converging to $g_n$ and discard enough initial terms that
$j(u_{n,m})\in O_n$ for every $m$.

By the [convergent diagonal theorem](pointwise-convergent-diagonal.md),
some $u_{a_k,b_k}$ with $a_k\to\infty$ converge to a function $h$.
Their images under $j$ converge both to $j(h)$ by continuity and
to $j(f)$ by the choice of the neighbourhoods. Thus $j(h)=j(f)$
and hence $h=f$. This gives $f\in S$.

We have proved that $S$ is sequentially closed. By sequentiality it
is closed, so $S=\overline A$. $\blacksquare$
