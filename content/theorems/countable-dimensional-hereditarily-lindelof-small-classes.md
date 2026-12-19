---
name: A continuum bound for countable-dimensional hereditarily Lindelöf spaces
kind: general
concerns:
  properties: [countable-dimensional, hereditarily-lindelof, cardinality-at-most-c]
status: lean
lean: TopologyByExample.SpreadDimension.of_hereditarilyLindelof
---
## Statement

Let $X$ be [countable-dimensional](../properties/countable-dimensional.md)
and [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
If every class of topologically indistinguishable points is countable,
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Write $X$ as a countable union of zero-dimensional subspaces. In each
piece choose one representative of every class it meets. Two distinct
representatives in that piece are distinguished by an open set and hence
by a clopen set. Thus the subspace of representatives is Hausdorff.

Each such subspace is hereditarily Lindelöf, so it has
[countable spread](hereditarily-lindelof-implies-countable-spread.md)
and its [points are $G_\delta$](t2-hereditarily-lindelof-implies-gdelta-points.md).
These two properties [bound its cardinality by the continuum](gdelta-points-countable-spread-implies-cardinality-at-most-c.md).
Taking the countably many pieces together gives at most $\mathfrak c$
representatives, each accounting for at most countably many points.
$\blacksquare$
