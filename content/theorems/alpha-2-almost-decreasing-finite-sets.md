---
name: 'Simultaneous infinite intersections from an almost decreasing family'
kind: general
concerns:
  properties: [alpha-2]
status: lean
lean: TopologyByExample.Alpha.Orthogonal.amalgamate_of_tower
---
## Statement

Let $I$ be a linearly ordered set such that for every $i\in I$
the set of predecessors of $i$ has size less than the
[bounding number](../axioms/bounding-number-aleph-one.md) $\mathfrak b$.
Let $(f_i)_{i\in I}$ be an unbounded family of strictly increasing maps
$\mathbb N\to\mathbb N$ for
[eventual domination](bounding-dominating-splitting-numbers.md).
Write $T_i=f_i[\mathbb N]$ and suppose $T_j\setminus T_i$ is finite
whenever $i<j$.

Let $(F_k)_{k\in\mathbb N}$ be finite subsets of $\mathbb N$ such
that each integer belongs to only finitely many $F_k$. Choose sets
$$
A_i\subseteq\bigcup_{k\in T_i}F_k.
$$
Call a set *orthogonal* if it meets each $A_i$ in a finite set.
For every sequence $(S_n)$ of infinite orthogonal sets there exists an
orthogonal $B\subseteq\bigcup_n S_n$ meeting each $S_n$ infinitely.

## Proof

*Avoiding all late sets at once.*
Construct $0=m_0<m_1<\dots$ recursively. At step $\ell$, for each
$n\le\ell$ choose $p_{n,\ell}\in S_n$ greater than $\ell$ outside
$\bigcup_{k<m_\ell}F_k$. Only finitely many points of $S_n$ are
excluded. Choose $m_{\ell+1}>m_\ell$ so large that
$$
p_{n,\ell}\in F_k\quad\Longrightarrow\quad
m_\ell\le k<m_{\ell+1}\qquad(n\le\ell).
$$
This uses the finiteness of the set of possible $k$ for each point.

Some $T_i$ misses infinitely many intervals $[m_\ell,m_{\ell+1})$.
Otherwise, for every $i$ and all sufficiently large $n$, each of the
$n+1$ intervals with $n\le\ell\le 2n$ meets $T_i$. This gives
$f_i(n)<m_{2n+1}$ eventually for every $i$, contradicting
unboundedness.

Fix such an $i$. Each set
$$
C_n=S_n\setminus\bigcup_{k\in T_i}F_k
$$
contains $p_{n,\ell}>\ell$ for arbitrarily large $\ell$, so is
infinite. Their union meets $A_j$ finitely for $j\ge i$, since the
intersection is contained in the finite union of $F_k$ over
$k\in T_j\setminus T_i$.

*Dealing with the earlier sets.*
For each $j<i$ let $b_j(n)=\max(\{0\}\cup(S_n\cap A_j))$.
There are fewer than $\mathfrak b$ of these functions, so take a
common eventual bound $g$. Put
$$
B=\bigcup_n\{p\in C_n:p>g(n)\}.
$$
For each $j<i$ only finitely many terms of this union can meet
$A_j$, and each meets it finitely. The argument for $j\ge i$
still applies, and only finitely many points of each $C_n$ have
been discarded. $\blacksquare$
