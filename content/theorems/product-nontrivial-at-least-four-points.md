---
name: A product of two spaces with at least two points each has at least four points
kind: transfer
operator: product
clauses:
  - [arg1.subsingleton, arg2.subsingleton, result.at-least-four-points]
status: lean
lean: TopologyByExample.SmallCardinalities.four_prod
---
## Statement

If $X$ and $Y$ have at least two points each, their [product](../operators/product.md)
has [at least four points](../properties/at-least-four-points.md).

## Proof

Choosing two points in each factor gives four distinct ordered pairs. $\blacksquare$
