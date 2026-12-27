---
name: A point with cocountable neighbourhoods
kind: general
concerns: {properties: [small-diagonal, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_cocountable
---
## Statement

A space with a [small diagonal](../properties/small-diagonal.md) is countable if some point has only
neighbourhoods with countable complement.

## Proof

Apply the [convergence criterion](small-diagonal-cocountable-limits.md)
to the family of all points, each taken once. $\blacksquare$
