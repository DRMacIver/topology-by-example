---
name: "The double-power-continuum indiscrete product has countable extent"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [result.countable-extent]
status: lean
lean: TopologyByExample.IndiscreteProducts.countableExtent
---
## Statement

For every space $X$ the [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak{c}}}}$ has [countable extent](../properties/countable-extent.md).

## Proof

An uncountable set contains a point $(x,i)$. For $j\ne i$ every neighbourhood of $(x,j)$ contains $(x,i)$, so $(x,j)$ is an accumulation point of the set. $\blacksquare$
