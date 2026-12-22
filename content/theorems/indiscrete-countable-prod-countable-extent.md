---
name: "The countable indiscrete product has countable extent"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [result.countable-extent]
status: lean
lean: TopologyByExample.IndiscreteProducts.countableExtent
---
## Statement

For every space $X$ the [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ has [countable extent](../properties/countable-extent.md).

## Proof

An uncountable set contains a point $(x,i)$. For $j\ne i$ every neighbourhood of $(x,j)$ contains $(x,i)$, so $(x,j)$ is an accumulation point of the set. $\blacksquare$
