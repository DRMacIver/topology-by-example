---
name: Countable type in countable products
kind: general
concerns:
  properties: [countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.pi
---
## Statement

A countable product of spaces each [of countable type](../properties/countable-type.md)
is of countable type.

## Proof

For compact $K$ in the product, each projection of $K$ is compact.
In each factor choose a compact set $L_i$ of countable character
containing that projection.
The product of the $L_i$ is compact and contains $K$.
It has countable character by the
[product theorem for compact sets](compact-countable-character-product-lemma.md). $\blacksquare$
