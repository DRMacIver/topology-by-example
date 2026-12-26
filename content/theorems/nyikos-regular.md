---
name: Regular first countable countably compact extensions
kind: general
status: lean
lean: TopologyByExample.Nyikos.regular_tfae
concerns:
  properties: [regular-hausdorff, first-countable, countably-compact]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Theorem 3.3"}
---
## Statement

The following are equivalent.

1. The [bounding number](../axioms/bounding-number-aleph-one.md)
   $\mathfrak b$ and the [splitting number](../axioms/splitting-number-aleph-one.md)
   $\mathfrak s$ both equal $\mathfrak c$.
2. Every [regular Hausdorff](../properties/regular-hausdorff.md)
   [first countable](../properties/first-countable.md) space of
   [weight](nyikos-weight.md) less than $\mathfrak c$ embeds densely in
   a regular Hausdorff first countable
   [countably compact](../properties/countably-compact.md) space.
3. The same dense embedding exists for every regular Hausdorff first
   countable space of cardinality less than $\mathfrak c$.

## Proof

*From the cardinal equalities to the weight assertion.* If $X$ is
empty, use $X$ itself. Otherwise [embed $X$](nyikos-embedding.md)
in the [first countable space of filters $P(X)$](nyikos-filters.md).
We keep track of pairs of open sets of $X$ so that shrinking
neighbourhoods remains possible after adjoining new points.

*The pairs.* Consider subspaces $Y\subseteq P(X)$ containing the
[dense copy of $X$](nyikos-base-copy.md). Equip $Y$ with a family
$D$ of pairs $(U,V)$ of open subsets of $X$ with $U\subseteq V$.
Require that for every $p\in Y$,

- each $W\in p$ admits $(U,V)\in D$ with $U\in p$ and $V\subseteq W$,
- for every $(U,V)\in D$, either $V\in p$ or $X\setminus U\in p$.

The second condition puts the closure in $Y$ of $O(U)\cap Y$
inside $O(V)\cap Y$, since $O(X\setminus U)$ is disjoint from
$O(U)$. The first condition now gives closed neighbourhoods inside
arbitrary open neighbourhoods. This gives regularity and, since
$P(X)$ is [Kolmogorov](../properties/t0.md), Hausdorffness.
Indeed, shrink a neighbourhood of one point missing the other and
use the complement of its closure at the other point.

Start at $X$ with all pairs from a base of size less than $\mathfrak c$
satisfying $\overline U\subseteq V$. Regularity gives the first condition
and the closure inclusion gives the second. The number of pairs is less
than $\mathfrak c$. Both conditions persist under unions of chains,
since any filter and pair in the union occur together at some stage.
Also $w(Y)\le |D|$ by the [weight bound for filters](nyikos-filter-weight.md)
applied to the first sets of the pairs. Thus $|Y|\le\mathfrak c$
whenever $|D|\le\mathfrak c$, by the [cardinality bound](nyikos-size.md).

*Thinning a sequence.* To apply the [iteration theorem](nyikos-iteration.md)
take $|D|<\mathfrak c$ and a sequence $(p_j)$ with no cluster point in
$Y$. For each $(U,V)\in D$ consider the set of $j$ with $V\in p_j$.
Since $|D|<\mathfrak s$, there is an infinite set of indices split
by none of these sets. Enumerate it increasingly to get a subsequence
$(q_n)$. For each pair, $V$ belongs either to all sufficiently late
$q_n$ or to none of them. In the former case put $T_{U,V}=V$.
In the latter put $T_{U,V}=X\setminus U$. In both cases
$T_{U,V}\in q_n$ eventually.

*Choosing neighbourhoods.* At each $q_n$ take a decreasing countable
base of its filter. Successively refine its members by pairs
$(B_{n,k},C_{n,k})$ from $D$ with $B_{n,k}\in q_n$, requiring also
$C_{n,k+1}\subseteq B_{n,k}$. This is possible by intersecting
the next requirement with the preceding inner set before refining.
For each $(U,V)$ choose a function $f_{U,V}$ such that
$C_{n,k}\subseteq T_{U,V}$ for all $k\ge f_{U,V}(n)$ whenever
$T_{U,V}\in q_n$. Since $|D|<\mathfrak b$, one function $f$
eventually dominates all these functions. Discard the first $f(n)$
pairs at $q_n$ and reindex from $0$. Now for each $(U,V)$ we have
$C_{n,0}\subseteq T_{U,V}$ for all sufficiently large $n$.

*The new limit.* Put
$$
L_i=\bigcup_{n\ge i}B_{n,i},
\qquad R_i=\bigcup_{n\ge i}C_{n,i}.
$$
Then $R_{i+1}\subseteq L_i\subseteq R_i$. The nonempty open sets
$R_i$ generate a filter $p\in P(X)$. We have $q_n\to p$, since
$R_i\in q_n$ for $n\ge i$. Each $T_{U,V}$ contains an entire $R_i$,
so the second condition holds at $p$ for every old pair. Adjoin
$p$ to $Y$ and the pairs $(L_i,R_i)$ to $D$. They give the required
refinements at $p$ and each $R_i$ belongs to $p$.

*The new pairs at old points.* Fix $r\in Y$. There is $W\in r$
with $W\notin q_n$ eventually, since $r$ was no cluster point.
Take an old pair $(U,V)$ refining $W$ at $r$. Then $V\notin q_n$
eventually, so all late $C_{n,0}$ miss $U$. If $R_i\notin r$,
then $C_{n,i}\notin r$ for every $n\ge i$. Thus $X\setminus B_{n,i}$
belongs to $r$ by the old pair condition. Intersect $U$ with these
complements for the finitely many indices where $C_{n,0}$ meets $U$.
The result belongs to $r$ and misses $L_i$. This proves the second
condition for the new pairs at $r$.

Only countably many pairs were added, so the iteration theorem gives
a countably compact $Y$ with the stated properties.

*From weight to cardinality.* The [weight bound for first countable spaces](nyikos-weight.md)
gives $w(X)\le\max\{\aleph_0,|X|\}$.

*From the cardinality assertion to the cardinal equalities.*
Zero-dimensional Hausdorff spaces are regular, since a clopen
neighbourhood is closed. Thus the third assertion gives the embeddings
in the [necessary bounds theorem](nyikos-necessary-bounds.md), which
yields $\mathfrak b=\mathfrak s=\mathfrak c$. $\blacksquare$
