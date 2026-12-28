---
name: 'Stability for continuous images'
order: 21
status: lean
lean: TopologyByExample.OrdinalTail.stability
---
## Statement

For an infinite cardinal $\kappa$, the following are equivalent.

* Every Tychonoff continuous image $Y$ of $G$ admitting a
  continuous bijection onto a Tychonoff space $Z$ of weight
  at most $\kappa$ has network weight at most $\kappa$.
* Either $\kappa\ge\aleph_1$ or $\operatorname{cf} I\ne\aleph_1$.

## Proof

*From the cardinal condition to stability.* Fix the maps
$G\to Y\to Z$. There are at most $\kappa$ continuous functions
$Z\to[0,1]$ sufficient to separate all points of $Z$.
Indeed, use a base of size at most $\kappa$ and, for each
ordered pair of basic sets which admit it, choose one function
below $1/3$ on the first and above $2/3$ on the second.
Complete regularity gives such a pair around any two distinct
points.

If $\operatorname{cf} I\ne\aleph_1$, each composite on $G$ is
controlled by one countable test by the
[factorisation argument](factor.md). If $\operatorname{cf} I=\aleph_1$,
use a cover by $\aleph_1$ [Lindelöf levels](levels.md).
On each level cover by countably many basic open sets of $G$
on which the composite is constant. Agreement on the union
of their coordinates forces equal values whenever even one
of the two points lies on that level.

In either case at most $\kappa$ coordinates control all the
composites. Their [patterns](tests.md) number at most $\kappa$,
since tail traces are determined by a first member or are
empty and only finite sums are taken. Thus $|Z|=|Y|\le\kappa$,
giving the network bound.

*From stability to the cardinal condition.* If
$\operatorname{cf} I=\aleph_1$, the
[first hit partition](extent.md), extended by assigning the
remaining clopen set to one cell, gives a continuous map onto
a discrete space of cardinality $\aleph_1$. This space maps
continuously and bijectively onto a subspace of $\mathbb R$
but has uncountable network weight. Hence $\kappa=\aleph_0$
is impossible. $\blacksquare$
