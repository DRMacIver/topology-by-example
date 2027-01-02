---
name: 'A generalised tower of size continuum with common intervals for strict exceedances'
kind: general
status: lean
lean: TopologyByExample.Alpha.large_tower
references:
  - source: haberl-szewczak-zdomskyy-miller
    locator: 'Problem 4.1'
    note: 'The two requirements for a family of size greater than $\aleph_1$.'
---
## Statement

Under the [row bounds hypothesis](alpha-scheduled-bounds.md)
there is a family $X$ of strictly increasing functions
$\mathbb N\to\mathbb N$ with $\aleph_1<|X|=\mathfrak c$
which is both an [$\aleph_1$-generalised tower](alpha-interval-lower.md)
and a [cofinite scale](alpha-interval-positive.md).
The same $X$ satisfies both of the following for each strictly
increasing $f:\mathbb N\to\mathbb N$.

1. Only countably many $x\in X$ satisfy
   [$x\le^*f$](bounding-dominating-splitting-numbers.md).
2. There is a strictly increasing $a:\mathbb N\to\mathbb N$
   such that for each $x\in X$ with $x\not\le^*f$ all but
   finitely many intervals $[a(n),a(n+1))$ contain a $k$ with
   $x(k)>f(k)$.

## Proof

The row bounds principle supplies
[an $\aleph_1$-generalised tower $X$ of size $\aleph_2$](alpha-interval-tower.md).
The [cardinal consequences of the hypothesis](alpha-scheduled-cardinals.md)
give $\mathfrak b=\aleph_1$ and $\mathfrak c=\aleph_2$.
Thus $|X|=\mathfrak c>\aleph_1$ and
[$X$ is a cofinite scale](alpha-interval-scale-tower.md).
At this same value of $\mathfrak b$ the
[interval theorem for cofinite scales](alpha-interval-partitions.md)
gives both requirements for $X$. $\blacksquare$

## The family of ranges

View the ranges $x[\mathbb N]$ as points of the subspace
$[\mathbb N]^\omega$ of infinite subsets of $\mathbb N$ in
[Cantor space](../spaces/cantor-set/index.md). These ranges
form a *$K$-Lusin set*, an uncountable family meeting each
compact subset of $[\mathbb N]^\omega$ in a countable set.

Indeed, distinct increasing enumerations have distinct ranges.
For any such compact subset, its enumerations have a
[pointwise bound](compact-support-bounds.md) $g$. Replace $g$
by $f(k)=k+\max_{i\le k}g(i)$ to make the bound strictly
increasing. The first requirement now gives countability of
the intersection. $\blacksquare$

The [comparison theorem](alpha-interval-models.md) gives a
countable transitive model for the sentence expressing the row bounds
hypothesis together with the two category conditions. The same tower also gives a
[compactified branch space failing the full transversal dichotomy](alpha-interval-full.md).
