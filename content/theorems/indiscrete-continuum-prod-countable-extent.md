---
name: "The continuum indiscrete product has countable extent"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [result.countable-extent]
status: lean
lean: TopologyByExample.IndiscreteProducts.countableExtent
---
## Statement

For every space $X$ the [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X\times I_{\mathfrak{c}}$ has [countable extent](../properties/countable-extent.md).

## Proof

An uncountable set contains a point $(x,i)$. For $j\ne i$ every neighbourhood of $(x,j)$ contains $(x,i)$, so $(x,j)$ is an accumulation point of the set. $\blacksquare$
