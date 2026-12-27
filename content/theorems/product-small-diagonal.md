---
name: Small diagonals and the separation of product factors
kind: transfer
operator: product
clauses:
  - [~result.small-diagonal, arg1.t1, arg2.countable]
  - [~arg1.small-diagonal, ~arg2.small-diagonal, ~arg1.t1, ~arg2.t1, result.small-diagonal]
  - [~arg1.small-diagonal, ~arg1.t1, ~arg1.countable, ~arg2.small-diagonal, result.small-diagonal]
exchange: true
lean_proof: >-
  ⟨TopologyByExample.SmallDiagonal.t1_or_countable,
  fun h k x y ↦ TopologyByExample.SmallDiagonal.prod h k (.inl x) (.inl y),
  fun h x y k ↦ TopologyByExample.SmallDiagonal.prod h k (.inl x) (.inr y)⟩
status: lean
lean: TopologyByExample.SmallDiagonal.prod
---
## Statement

When a [product](../operators/product.md) has a [small diagonal](../properties/small-diagonal.md), each factor
is [T₁](../properties/t1.md) if the other is uncountable.
Two spaces with [small diagonals](../properties/small-diagonal.md) have a product with a small diagonal if both are
T₁, or if one of them is at once countable and T₁.

## Proof

For nonempty factors this follows from the
[product criterion](small-diagonal-binary-products.md).
An empty factor is both T₁ and countable, and makes the product empty,
hence of [small diagonal](countable-implies-small-diagonal.md). $\blacksquare$
