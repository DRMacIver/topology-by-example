---
name: 'Obtaining $\alpha_1$ from the weights of compact subgroups'
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, compact, alpha-1]
status: lean
lean: TopologyByExample.Alpha.Absorber.one_of_open
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
whose [compact](../properties/compact.md) subgroups all have weight
less than the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$. Suppose the identity $e$ belongs to a sequentially open
set $U$ contained in a compact set $C$. Here sequential openness means
that every sequence converging to a point of $U$ is eventually in $U$.
Then $G$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

By translation it suffices to consider countably infinite sets $S_n$
converging to $e$. We first choose cofinite subsets $R_n\subseteq S_n$
so that all ordered finite products, taking at most one factor from
each $R_n$ in increasing order of $n$, belong to $U$.

At stage $n$ let $P_n$ be the set of products allowed by the previous
choices, including the empty product $e$. It is
[sequentially compact](../properties/sequentially-compact.md), being
the continuous image of the finite product of the $R_i\cup\{e\}$ for
$i<n$. Indeed, each factor is sequentially compact since a sequence
there either repeats a term infinitely often or converges to $e$.
By induction $P_n\subseteq U$.

For all but finitely many $y\in S_n$ we have $P_n y\subseteq U$.
Otherwise choose distinct $y_j\in S_n$ and $p_j\in P_n$ with
$p_j y_j\notin U$. Along a subsequence $p_j\to p\in P_n$ while
$y_j\to e$, contradicting sequential openness at $p$. Take $R_n$ to
consist of all the good choices of $y$.

Let $T_m$ consist of the ordered products from indices at least $m$,
including $e$. Since $T_m\subseteq C$, the intersection
$K=\bigcap_m\overline{T_m}$ is a
[compact subgroup](group-ordered-tail-products.md). Take a base of
neighbourhoods of $e$ in $K$ of size less than $\mathfrak b$. By
[regularity](admits-group-implies-completely-regular.md) choose, for
each base member, a closed neighbourhood $W_i$ of $e$ in $G$ whose
trace on $K$ lies in that member. Thus $K\cap\bigcap_i W_i=\{e\}$.

Enumerate each $R_n$ without repetitions. For each $i$ choose a
function $f_i:\mathbb N\to\mathbb N$ such that the terms of $R_n$
from position $f_i(n)$ onwards lie in $W_i$. Take a single eventual
upper bound $f$ for these functions. Let $A$ be the union of the
tails starting at $f(n)$ in the respective rows. Then $S_n\setminus A$
is finite for every $n$, and $A\setminus W_i$ is finite for every $i$,
since each of the finitely many exceptional rows contributes only
finitely many points outside $W_i$.

If an open neighbourhood $V$ of $e$ missed infinitely many points of
$A$, compactness of $C$ would give an accumulation point $z$ of
$A\setminus V$. For each $m$ only finitely many points of $A\setminus V$
come from rows before $m$. All later rows lie in $T_m$, so
$z\in\overline{T_m}$. Thus $z\in K$. Also $z\in W_i$ for every $i$,
since each $W_i$ is closed and misses only finitely many points of $A$.
This gives $z=e$, impossible since $V$ misses $A\setminus V$. Hence
$A$ converges to $e$. $\blacksquare$
