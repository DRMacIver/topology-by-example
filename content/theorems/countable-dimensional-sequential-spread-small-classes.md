---
name: A continuum bound for countable-dimensional sequential spaces of countable spread
kind: general
concerns:
  properties: [sequential, countable-dimensional, countable-spread, cardinality-at-most-c]
status: lean
lean: TopologyByExample.SpreadDimension.of_sequential
---
## Statement

Let $X$ be a [countable-dimensional](../properties/countable-dimensional.md)
[sequential](../properties/sequential.md) space of
[countable spread](../properties/countable-spread.md).
If every class of topologically indistinguishable points is countable,
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

There are [at most $\mathfrak c$ classes](countable-dimensional-sequential-spread-quotient.md).
Their union has cardinality at most
$\mathfrak c\cdot\aleph_0=\mathfrak c$. $\blacksquare$
