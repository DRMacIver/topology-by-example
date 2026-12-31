---
name: A D-space times a countable T₁ space
kind: transfer
operator: product
clauses:
  - [~arg1.van-douwen-d-space, ~arg2.countable, ~arg2.t1, result.van-douwen-d-space]
exchange: true
status: lean
lean: TopologyByExample.VanDouwenDSpace.prod_countable
lean_proof: >-
  fun h _ _ ↦ TopologyByExample.VanDouwenDSpace.prod_countable h
---
## Statement

The [product](../operators/product.md) of a
[D-space](../properties/van-douwen-d-space.md) $X$ and a
[countable](../properties/countable.md) [$T_1$](../properties/t1.md)
space $Y$ is a D-space.

## Proof

For each $y\in Y$ the slice $X\times\{y\}$ is closed and homeomorphic
to $X$. The slices give a [countable closed cover by D-spaces](van-douwen-d-space-layers.md).
If $Y$ is empty the empty kernel works. $\blacksquare$
