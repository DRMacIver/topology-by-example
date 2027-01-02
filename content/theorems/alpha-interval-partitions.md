---
name: 'A cofinite scale at $\mathfrak b=\aleph_1$ gives common intervals for strict exceedances'
kind: general
axioms: [bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.CofiniteScale.exceedance
references:
  - source: haberl-szewczak-zdomskyy-miller
    locator: 'Problem 4.1'
    note: 'The countability and interval requirements for increasing enumerations.'
---
## Statement

For functions $x,f:\mathbb N\to\mathbb N$ put
$[x>f]=\{k\mid x(k)>f(k)\}$. Write
[$x\le^* f$](bounding-dominating-splitting-numbers.md)
when this set is finite.

Consider the following two requirements on a family $X$ of
strictly increasing functions $\mathbb N\to\mathbb N$.
For every strictly increasing $f:\mathbb N\to\mathbb N$,

1. $\{x\in X\mid x\le^*f\}$ is countable.
2. There exists a strictly increasing $a:\mathbb N\to\mathbb N$
   such that for every $x\in X$ with $x\not\le^*f$,
   $$
    [a(n),a(n+1))\cap[x>f]\ne\emptyset
    \quad\text{for all but finitely many }n.
   $$

If [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md)
and $X$ is a [cofinite scale](alpha-interval-positive.md), then
$X$ satisfies both requirements.

## Proof

*The bounded part.* For the given $f$ take a strictly increasing $t$
such that $U=[t>f]$ is infinite and
$C=\{x\in X\mid t\not\le^*x\}$ has size below $\mathfrak b$.
Then $C$ is countable. Every $x$ with $x\le^*f$ lies in $C$,
since $t\le^*x\le^*f$ would make $U$ finite.

*One sequence of intervals.* Take the countable family
$$
 \mathcal E=\{U\}\cup
 \{[x>f]\mid x\in C,\ x\not\le^*f\}
$$
of infinite sets. List it as $E_0,E_1,\dots$, with repetitions
if finite. Starting with $a(0)=0$, choose $a(n+1)>a(n)$ so
that $[a(n),a(n+1))$ meets every $E_j$ with $j\le n$.
Each of these finitely many sets has a point above $a(n)$,
so a common upper endpoint exists.

This gives the required hits for every $x\in C$ with
$x\not\le^*f$. For $x\in X\setminus C$ the set $[x>f]$
contains all but finitely many members of $U$. Since all the
sufficiently late disjoint intervals meet $U$, all sufficiently
late ones meet $[x>f]$ as well. $\blacksquare$

Together the two requirements give
[$G_\delta$ separation in Baire space](alpha-interval-separation.md).
The [comparison of two hypotheses](alpha-interval-models.md)
addresses the existence of families of size greater than $\aleph_1$.
