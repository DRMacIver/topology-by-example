---
name: 'A $k$-Menger strategy and compact saturations preserve the $\alpha$-properties at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.strategically-k-menger, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.game_generated
lean_proof: >-
  ⟨fun g r c w k ↦ @TopologyByExample.OnePointTests.game_generated X t r c w k g .one,
  fun g r c w k ↦ @TopologyByExample.OnePointTests.game_generated X t r c w k g .half,
  fun g r c w k ↦ @TopologyByExample.OnePointTests.game_generated X t r c w k g .two,
  fun g r c w k ↦ @TopologyByExample.OnePointTests.game_generated X t r c w k g .three,
  fun g r c w k ↦ @TopologyByExample.OnePointTests.game_generated X t r c w k g .four⟩
---
## Statement

Suppose $X$ is a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_2$-space](../properties/k2-space.md) that is
[$R_0$](../properties/r0.md), [coherent](../properties/coherent.md)
and [well-filtered](../properties/well-filtered.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

The space $X$ is a [$k_1$-space](k2-space-implies-k1-space.md).
The saturation of a compact set is
[closed and compact](one-point-compact-saturations.md).
Any row converging to $\infty$ therefore meets the saturation,
and hence the original compact set, only finitely. Apply the
[compact-finiteness test](one-point-alpha-compact-finite-test.md). $\blacksquare$
