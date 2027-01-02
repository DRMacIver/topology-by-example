---
name: 'Cofinite capture on every row from one enumeration'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, countable]
  spaces: [cantor-set, star-branch-space]
status: lean
lean: TopologyByExample.Alpha.allRowsAt_of_analytic
---
## Statement

Let $x\in X$ and let $f:\mathbb N\to X$ be a surjection, possibly
with repetitions. Regard sets of indices as their characteristic
functions in [Cantor space](../spaces/cantor-set/index.md).
Suppose at least one of the following families of sets $I\subseteq\mathbb N$
is [analytic](../glossary/analytic-and-projective-sets.md).

* The sets $I$ for which every neighbourhood of $x$ contains all but
  finitely many points of $f[I]$.
* The sets $I$ for which some neighbourhood of $x$ misses $f[I]$
  entirely.

Then [cofinite capture on every row](transversal-all-rows.md) holds
at $x$.

## Proof

Take disjoint countably infinite rows $S_n$ converging to $x$ such
that for every thinning some set converging to $x$ meets each
thinned row. Choosing one point of this set in each thinned row
gives a full transversal converging to $x$.

Surjectivity puts all the rows in $f[\mathbb N]$. The
[analytic criterion for these rows](transversal-analytic-rows.md)
therefore gives one set converging to $x$ that contains all but
finitely many points of every $S_n$. By the
[disjoint row test](transversal-all-rows.md), this suffices.
$\blacksquare$

## An example failing the partial transversal dichotomy

Enumerate the [space of stars and branches](../spaces/star-branch-space/index.md)
by listing the finite words of natural numbers. At the root the first
family is [$F_\sigma$](../spaces/star-branch-space/results/convergence-codes.md),
hence [Borel](../glossary/g-delta-and-f-sigma-sets.md) and
[analytic](../glossary/analytic-and-projective-sets.md).
Thus cofinite capture on every row holds there. Every other point
is isolated, so no infinite row converges to it.

Thus the space has cofinite capture on every row. The
[partial transversal dichotomy fails at the root](../spaces/star-branch-space/partial-transversal-dichotomy.md).
