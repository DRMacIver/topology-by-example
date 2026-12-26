---
name: Pointwise countable type in countable products
kind: general
concerns:
  properties: [pointwise-countable-type]
status: lean
lean: TopologyByExample.PointwiseCountableType.pi
---
## Statement

A countable product of spaces each [of pointwise countable type](../properties/pointwise-countable-type.md)
is of pointwise countable type.

## Proof

Given a point $(x_i)$ in the product, in each factor choose a compact
set $L_i$ of countable character containing $x_i$.
The product of the $L_i$ is compact and contains $(x_i)$.
It has countable character by the
[product theorem for compact sets](compact-countable-character-product-lemma.md). $\blacksquare$
