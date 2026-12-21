---
name: Stars of spaces of cardinality at most $\mathfrak c$
kind: transfer
operator: point-star
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PointStar.cardinality
lean_proof: TopologyByExample.PointStar.cardinality
---
## Statement

If $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md),
so does its [star of pointed copies](../operators/point-star.md).

## Proof

There are at most $\mathfrak c$ branches since their indices lie in
$\mathbb N\times X$. Each branch has at most $\mathfrak c$ points.
Their union with a singleton has cardinality at most
$\mathfrak c\cdot\mathfrak c+1=\mathfrak c$. $\blacksquare$
