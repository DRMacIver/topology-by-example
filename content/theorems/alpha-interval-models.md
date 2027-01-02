---
name: 'Large $K$-Lusin sets with common intervals at fixed values of the cardinal characteristics'
kind: general
status: lean
lean: TopologyByExample.Alpha.exceedance_comparison
references:
  - source: haberl-szewczak-zdomskyy-miller
    locator: 'Problem 4.1'
    note: 'The question asks for a family of size greater than $\aleph_1$ satisfying both requirements.'
---
## Statement

Consider the existence of a set $X$ of more than $\aleph_1$
strictly increasing functions $\mathbb N\to\mathbb N$ with
the following [two properties](alpha-interval-partitions.md)
for each strictly increasing test function $f:\mathbb N\to\mathbb N$.

* Only countably many $x\in X$ satisfy $x\le^* f$.
* Some strictly increasing $a:\mathbb N\to\mathbb N$ works
  for every $x\in X$ with $x\not\le^* f$. For each such $x$,
  all but finitely many $[a(n),a(n+1))$ meet
  $\{k\mid x(k)>f(k)\}$.

Here $x\le^* f$ means [eventual domination](bounding-dominating-splitting-numbers.md).
For such an uncountable $X$ the first condition makes the
[family of ranges a $K$-Lusin set](alpha-interval-large.md).

Take the two hypotheses below, using the
[uniformity](../axioms/meagre-uniformity-aleph-one.md)
and [covering number](../axioms/meagre-covering-aleph-one.md)
of the meagre ideal.

1. The [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
   holds and $\operatorname{non}(\mathcal M)=\aleph_1$.
2. The [row bounds hypothesis](alpha-scheduled-bounds.md)
   holds and $\operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M)$.

For each hypothesis there is a closed first-order sentence of set
theory equivalent to it in the ambient universe and satisfied by
a countable transitive model of ZFC.

Each hypothesis implies the same
[cardinal values](alpha-bounds-diagram.md),
$$
\begin{aligned}
 \operatorname{add}(\mathcal M)&=\operatorname{non}(\mathcal M)
 =\operatorname{add}(\mathcal N)=\operatorname{cov}(\mathcal N)=\aleph_1,\\
 \mathfrak b&=\mathfrak p=\mathfrak t=\mathfrak h=\mathfrak s=\aleph_1,\\
 \operatorname{cov}(\mathcal M)&=\operatorname{cof}(\mathcal M)
 =\operatorname{non}(\mathcal N)=\operatorname{cof}(\mathcal N)=\aleph_2,\\
 \mathfrak d&=\mathfrak r=\mathfrak c=\aleph_2.
\end{aligned}
$$
Under the first hypothesis every family satisfying the two
properties has size at most $\aleph_1$. Under the second there
is such a family of size $\mathfrak c>\aleph_1$ which is also
an [$\aleph_1$-generalised tower](alpha-interval-lower.md)
and a [cofinite scale](alpha-interval-positive.md).

## Proof

*The two consistency statements.* The
[trace construction with small uniformity](alpha-bounds-negative.md)
gives the sentence and model for the first hypothesis.
The [row bounds construction with both category requirements](alpha-bounds-category.md)
gives them for the second.

*Common cardinal values.* The trace hypothesis includes
$\mathfrak c=\aleph_2$ and $\operatorname{cov}(\mathcal M)>\aleph_1$.
The [row bounds hypothesis also gives $\mathfrak c=\aleph_2$](alpha-scheduled-cardinals.md).
Thus either hypothesis supplies the continuum and the two
category values needed for the [cardinal diagram](alpha-bounds-diagram.md).

*The size question.* The trace clause alone gives the
[upper bound $\aleph_1$](alpha-interval-trace.md), since
the intervals give separation of countable sets in Baire space.
Under the second hypothesis use the
[large generalised tower](alpha-interval-large.md). Its range
codes form a $K$-Lusin set, and the increasing enumerations
satisfy both properties with the partition chosen before $x$.
$\blacksquare$
