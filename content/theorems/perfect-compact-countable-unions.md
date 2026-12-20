---
name: 'A countable union of second-countable subspaces in a perfectly normal compactum'
kind: general
status: lean
lean: TopologyByExample.Crossing.secondCountable_sUnion
concerns:
  properties: [compact, t2, perfectly-normal, second-countable]
---
## Statement

In a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[perfectly normal](../properties/perfectly-normal.md) space $X$,
the union of a countable family of [second-countable](../properties/second-countable.md)
subspaces is second countable.

## Proof

For each subspace choose a countable base. For each basic set
$B$ choose a continuous real function vanishing precisely on its
closure in $X$, using perfect normality. Take the diagonal $q$ of
all these countably many functions. Each point $x$ of the union
is alone in its fibre. Indeed, separate $x$ from a given different
point $z\in X$ by disjoint open neighbourhoods. In a subspace
containing $x$ take $B$ containing $x$ inside the first neighbourhood.
Its closure misses $z$.

The restriction of $q$ to the union is an embedding. For any
open neighbourhood $V$ of $x$, the closed image $q[X\setminus V]$
misses $q(x)$, giving continuity of the inverse. The countable
product of real lines has a countable base. $\blacksquare$
