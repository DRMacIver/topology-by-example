---
name: 'A submaximal product has a discrete factor'
kind: transfer
operator: product
clauses:
  - [~result.submaximal, arg1.discrete, arg2.discrete]
status: lean
lean: TopologyByExample.SubmaximalSpace.product_constraint
---
## Statement

If the [product](../operators/product.md) $X\times Y$ is
[submaximal](../properties/submaximal.md), at least one of $X,Y$ is
[discrete](../properties/discrete.md).

## Proof

If $Y$ has a nonisolated point $y$, the set $X\times\{y\}$ has empty
interior. Each subset of this copy of $X$ therefore has empty interior in
the product and hence is closed there by submaximality. Every subset of
$X$ is thus closed. $\blacksquare$
