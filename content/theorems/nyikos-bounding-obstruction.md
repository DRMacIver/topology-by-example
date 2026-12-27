---
name: A locally compact space of size at most $\mathfrak b$ with no first countable countably compact Hausdorff extension
kind: general
status: lean
lean: TopologyByExample.Nyikos.exists_bounding_counterexample
concerns:
  properties: [locally-compact, zero-dimensional, first-countable, separable, t2, countably-compact]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Proposition 5.1"}
---
## Statement

There is a [locally compact](../properties/locally-compact.md),
[zero-dimensional](../properties/zero-dimensional.md),
[first countable](../properties/first-countable.md),
[separable](../properties/separable.md) Hausdorff space of cardinality at
most the [bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$ which embeds in no first countable
[countably compact](../properties/countably-compact.md) Hausdorff space.

## Proof

We use an unbounded family of functions to force a subsequence of
column points and a sequence on a graph to have the same limit.

*The family.* Take an unbounded family of $\mathfrak b$ functions
$\mathbb N\to\mathbb N$ for eventual domination. Replace each $f$
by a strictly increasing function $b_f$ that dominates it pointwise,
in such a way that distinct replacements agree only finitely often.
Indeed, assign distinct natural numbers to all nonempty finite lists
of natural numbers. Use the list of values of $f$ through $n$ to
choose $b_f(n)$ from a separate infinite subset of $\mathbb N$ for
each list, using pairwise disjoint subsets. Choose the least available
number at least $f(n)$ and larger than all earlier choices for $f$.
The resulting family $\mathcal B$ is still unbounded.

*The space.* In $D=\mathbb N\times\mathbb N$ take all columns
$C_i=\{i\}\times\mathbb N$ and all graphs $G_b$ for $b\in\mathcal B$.
Two distinct members of this family have finite intersection.
Make $D$ discrete and open, and add a point $p_A$ for each member $A$.
A neighbourhood base at $p_A$ consists of
$$
\{p_A\}\cup(A\setminus F),\qquad F\subseteq D\text{ finite}.
$$
These sets and the isolated singletons form a base, since
intersections at the same added point amount to enlarging $F$.
Finite intersections between different members allow disjoint
neighbourhoods of any two added points. Any isolated point can be
omitted from a neighbourhood of an added point. Thus the space is
Hausdorff. Each displayed neighbourhood is compact, since any open
set containing its added point covers all but finitely many of its
points. These compact open sets are clopen. The bases are countable,
$D$ is countable and dense, and the cardinality is at most $\mathfrak b$
since [$\mathfrak b$ is infinite](bounding-dominating-splitting-numbers.md).

*The obstruction.* Suppose the space is a subspace of a first countable
countably compact Hausdorff space $Y$. The column points have a
[cluster point](../properties/countably-compact.md) $y$ in $Y$.
Take a decreasing countable open neighbourhood base $(V_k)$ at $y$.
Choose strictly increasing $i_k$ with $p_{C_{i_k}}\in V_k$. There
is $g(k)$ such that $(i_k,m)\in V_k$ whenever $m\ge g(k)$.

Some $b\in\mathcal B$ satisfies $b(i_k)>g(k)$ for infinitely many
$k$. Otherwise $j\mapsto g(\min\{k:i_k\ge j\})$ would eventually
dominate every $b$, since each is increasing. Along those infinitely
many $k$, the points $(i_k,b(i_k))$ tend to $y$ and also to $p_{G_b}$.
Hausdorffness gives $y=p_{G_b}$. But $p_{C_{i_k}}\to y$, and the
displayed neighbourhoods at $p_{G_b}$ contain no column points.
This is impossible. $\blacksquare$
