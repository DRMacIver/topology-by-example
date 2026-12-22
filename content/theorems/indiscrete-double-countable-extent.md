---
name: "The indiscrete double has countable extent"
kind: transfer
operator: indiscrete-double
clauses:
  - [result.countable-extent]
status: lean
lean: TopologyByExample.IndiscreteProducts.double_countableExtent
---
## Statement

For every space $X$ the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [countable extent](../properties/countable-extent.md).

## Proof

An uncountable set contains a point $(x,i)$. For $j\ne i$ every neighbourhood of $(x,j)$ contains $(x,i)$, so $(x,j)$ is an accumulation point of the set. $\blacksquare$
