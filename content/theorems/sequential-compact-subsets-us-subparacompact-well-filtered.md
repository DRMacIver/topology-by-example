---
name: Well-filteredness from subparacompactness and sequential compactness of compact subsets
kind: general
concerns:
  properties: [subparacompact, unique-sequential-limits, compact, sequentially-compact, well-filtered]
status: lean
lean: TopologyByExample.wellFiltered_of_US_subparacompact
---
## Statement

Suppose $X$ is [subparacompact](../properties/subparacompact.md)
with [unique sequential limits](../properties/unique-sequential-limits.md).
If each [compact](../properties/compact.md) subset of $X$ is
[sequentially compact](../properties/sequentially-compact.md), then $X$
is [well-filtered](../properties/well-filtered.md).

## Proof

By the [countable intersection criterion](countable-intersections-us-well-filtered.md),
it suffices to show that every nonempty subspace $F$ in which any
countable family of nonempty open sets has nonempty intersection is
a singleton.

Suppose $p,q\in F$ are distinct. Since $X$ is
[$T_1$](unique-sequential-limits-implies-t1.md), the complements of
$\{p\}$ and $\{q\}$ form an open cover of $X$. Take a sequence of
open refinements witnessing subparacompactness. At each stage choose
one member containing $p$ and one containing $q$. They must be distinct
because no member of the original cover contains both points.

The traces of all these chosen sets on $F$ have a common point.
It belongs to at least two members of each refinement, contradicting
the choice of the sequence. $\blacksquare$
