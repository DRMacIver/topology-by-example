---
name: 'Strong Fréchet–Urysohn selection in powers of core-compact $\alpha_3$ spaces'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.frechet-urysohn, ~arg1.core-compact, ~arg1.alpha-3, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.power_core
lean_proof: >-
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.power_core
---
## Statement

Suppose a [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space with [$\alpha_3$](../properties/alpha-3.md) is
[core-compact](../properties/core-compact.md).
Its [countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Apply the [countable product theorem](countable-products-alpha-3-frechet-mixed.md)
to copies of the space. $\blacksquare$
