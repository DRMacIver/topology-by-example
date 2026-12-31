---
name: 'Strong Fréchet–Urysohn selection in powers of regular countably compact $\alpha_3$ spaces'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.frechet-urysohn, ~arg1.regular, ~arg1.countably-compact, ~arg1.alpha-3, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.power
lean_proof: >-
  fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.power
---
## Statement

Suppose a [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space with [$\alpha_3$](../properties/alpha-3.md) is
[regular](../properties/regular.md) and
[countably compact](../properties/countably-compact.md).
Its [countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Apply the [countable product theorem](countable-products-alpha-3-frechet-mixed.md)
to copies of the space. $\blacksquare$
