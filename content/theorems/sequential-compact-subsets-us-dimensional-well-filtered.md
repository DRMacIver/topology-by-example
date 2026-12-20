---
name: Well-filteredness from sequential compactness of compact subsets and countable dimension
kind: general
concerns:
  properties: [unique-sequential-limits, countable-dimensional, compact, sequentially-compact, well-filtered]
status: lean
lean: TopologyByExample.wellFiltered_of_US_dimensional
---
## Statement

Suppose $X$ is [countable-dimensional](../properties/countable-dimensional.md)
and has [unique sequential limits](../properties/unique-sequential-limits.md).
If every [compact](../properties/compact.md) subset is
[sequentially compact](../properties/sequentially-compact.md),
then $X$ is [well-filtered](../properties/well-filtered.md).

## Proof

Apply the [countable intersection criterion](countable-intersections-us-well-filtered.md).
Let $F$ be a nonempty subspace in which any countable family of
nonempty open sets has nonempty intersection. Write $X$ as a countable
union of [zero-dimensional](../properties/zero-dimensional.md) subspaces
$Z_n$. Some $F\cap Z_n$ is dense in $F$, since otherwise the nonempty
relatively open sets $F\setminus\overline{F\cap Z_n}$ would have
empty intersection.

Since [$X$ is $T_1$](unique-sequential-limits-implies-t1.md), the
clopen base of $Z_n$ separates distinct points by disjoint neighbourhoods.
But any two nonempty relatively open sets in $F\cap Z_n$ intersect.
Indeed, the open sets in $F$ inducing them have nonempty intersection,
which meets $F\cap Z_n$ by density. Hence $F\cap Z_n$ is a singleton.
Its point is closed, so $F$ too is a singleton. $\blacksquare$
