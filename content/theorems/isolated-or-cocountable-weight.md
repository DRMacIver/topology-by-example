---
name: Weight bound from cocountable neighbourhoods at non-isolated points
kind: general
status: lean
lean: TopologyByExample.weightAtMostContinuum_of_isolated_or_cocountable
concerns:
  properties: [cardinality-at-most-c, weight-at-most-c]
---
## Statement

Let $X$ be a space of [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) in which every open neighbourhood of each non-isolated point has countable complement. Then $X$ has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

Take all open singletons and all open sets with countable complement. These form a basis, since at a non-isolated point every open neighbourhood is already in the family.

There are at most $\mathfrak{c}$ open singletons. Every nonempty countable subset of $X$ is the range of a sequence, and there are at most $\mathfrak{c}^{\aleph_0}=\mathfrak{c}$ sequences. Thus even including the empty set there are at most $\mathfrak{c}$ possible complements, giving the same bound for the size of the basis. $\blacksquare$
