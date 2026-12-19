---
name: Simultaneous choices from countably many clopen families
kind: general
concerns:
  properties: [zero-dimensional, sequential, lindelof]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.clopen_schedules
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md)
with a decreasing sequence of clopen sets whose intersection is not
open. Let $2=\{0,1\}$ be discrete and suppose the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,2)$ is [sequential](../properties/sequential.md).

Let $V_{i,m}$ be clopen subsets of $X$ for $i,m\in\mathbb N$.
Suppose that for every $i$ each finite subset of $X$ lies in some
$V_{i,m}$. There is a countable family of functions
$a_d\colon\mathbb N^2\to\mathbb N$, indexed by $d\in\mathbb N$,
such that for every $x\in X$ some $d$ satisfies
$$
x\in\bigcap_{i\le k}V_{i,a_d(k,i)}
\qquad\text{for all sufficiently large }k.
$$

## Proof

For each $n$ enumerate the intersections
$$
\bigcap_{i\le n} V_{i,m_i}
$$
as $W_{n,j}$, listing all tuples $(m_0,\ldots,m_n)$. These sets
are clopen and each finite subset lies in such an intersection,
since one can choose $m_i$ separately for each $i$.

By the [local selection theorem](sequential-boolean-local-selections.md),
each point has a clopen neighbourhood $H$ and a sequence of these
intersections, the $k$th from some row $n_k\ge k$, to which every
point of $H$ belongs eventually. Keeping only the factors with
$i\le k$ enlarges the intersection. Their column indices therefore
supply one function $a$ that works on all of $H$.

Sequentiality gives [countable tightness](sequential-implies-countable-tightness.md),
so $X$ is [$\omega$-Lindelöf](pointwise-function-space-omega-zero-dimensional.md),
hence [Lindelöf](omega-lindelof-finite-powers.md). Select countably
many of the neighbourhoods $H$ covering $X$ and take the associated
functions. $\blacksquare$
