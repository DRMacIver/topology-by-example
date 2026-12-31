---
name: 'Strong Fréchet–Urysohn selection in powers from $\alpha_3$ and pointwise countable type'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.frechet-urysohn, ~arg1.r1, ~arg1.pointwise-countable-type, ~arg1.alpha-3, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.power_type
lean_proof: >-
  fun _ _ h _ ↦ TopologyByExample.Alpha.CompactProducts.power_type h
---
## Statement

Suppose a [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space with [$\alpha_3$](../properties/alpha-3.md) is
[$R_1$](../properties/r1.md) and
of [pointwise countable type](../properties/pointwise-countable-type.md).
Its [countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Apply the [countable product theorem](countable-products-alpha-3-frechet-mixed.md)
to copies of the space. $\blacksquare$
