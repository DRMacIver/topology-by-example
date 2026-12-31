---
name: 'Local relative compactness of W-spaces from selection at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.r1, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.regular, arg1.locally-relatively-compact]
status: lean
lean: TopologyByExample.WSpace.relative_at_of_four
lean_proof: >-
  ⟨@TopologyByExample.WSpace.relative_fan_r1 X t,
  @TopologyByExample.WSpace.relative_four_regular X t⟩
---
## Statement

Let $X$ be a [$W$-space](../properties/w-space.md) and $X^*$ its
[one-point compactification](../operators/one-point-compactification.md).
Either of the following conditions makes $X$
[locally relatively compact](../properties/locally-relatively-compact.md).

* $X$ is [$R_1$](../properties/r1.md) and $X^*$ has
  [countable fan tightness](../properties/countable-fan-tightness.md).
* $X$ is [regular](../properties/regular.md) and $X^*$ is
  [sequential](../properties/sequential.md) with [$\alpha_4$](../properties/alpha-4.md).

## Proof

In both cases compact subsets of $X$ have
[compact closure](one-point-alpha-4-pointwise-countable-type-local.md).
Apply the [fan tightness test](one-point-w-space-fan-test.md) in
the first case. In the second, each point has a closed neighbourhood
base, so apply the [diagonal selection test](one-point-w-space-alpha-4-test.md). $\blacksquare$
