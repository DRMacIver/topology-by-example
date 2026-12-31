---
name: 'Sequential products with a strongly Fréchet–Urysohn factor'
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg1.r1, ~arg1.pointwise-countable-type, ~arg2.strongly-frechet-urysohn, result.sequential]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_type
lean_proof: >-
  fun _ _ h k ↦ TopologyByExample.Alpha.CompactProducts.sequential_type h k
---
## Statement

The [product](../operators/product.md) of a
[sequential](../properties/sequential.md) [$R_1$](../properties/r1.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
and a [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space is sequential.

## Proof

Let the spaces be $X,Y$ in that order, and let $A$ be sequentially
closed in their product. For each $y\in Y$, the section
$\{z:(z,y)\in A\}$ is sequentially closed in $X$, hence closed.
By the [cluster point argument](r1-pointwise-countable-type-clustering.md)
we may [approach every $(x,y)\in\overline A$ along its fibre](sequential-closure-on-a-fibre.md).
All the sequence limits used there lie in $A$, so $x$ belongs to
the closed section at $y$. Thus $A$ is closed. $\blacksquare$
