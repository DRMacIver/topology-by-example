---
name: 'Fréchet–Urysohn products using $\alpha_3$ and pointwise countable type'
kind: transfer
operator: product
clauses:
  - [~arg1.frechet-urysohn, ~arg1.r1, ~arg1.pointwise-countable-type, ~arg2.frechet-urysohn, ~arg2.alpha-3, result.frechet-urysohn]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.frechet_type
lean_proof: >-
  fun _ _ h _ _ ↦ TopologyByExample.Alpha.CompactProducts.frechet_type h
---
## Statement

The [product](../operators/product.md) of two
[Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces is
Fréchet–Urysohn if one factor is [$R_1$](../properties/r1.md) and
of [pointwise countable type](../properties/pointwise-countable-type.md)
and the other has [$\alpha_3$](../properties/alpha-3.md).

## Proof

The [compact set argument](r1-pointwise-countable-type-clustering.md)
supplies the decreasing neighbourhoods required in the
[$\alpha_3$ product criterion](product-alpha-3-frechet-clustering.md).
$\blacksquare$
