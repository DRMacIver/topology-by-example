---
name: 'The $\alpha$-properties at infinity for pseudoradial $R_1$ spaces with a $k$-Menger strategy'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.strategically-k-menger, ~arg1.r1, ~arg1.pseudoradial, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~arg1.r1, ~arg1.pseudoradial, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~arg1.r1, ~arg1.pseudoradial, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~arg1.r1, ~arg1.pseudoradial, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~arg1.r1, ~arg1.pseudoradial, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.game_preregular
lean_proof: >-
  ⟨fun g r p ↦ @TopologyByExample.OnePointTests.game_preregular X t r g (.inr p) .one,
  fun g r p ↦ @TopologyByExample.OnePointTests.game_preregular X t r g (.inr p) .half,
  fun g r p ↦ @TopologyByExample.OnePointTests.game_preregular X t r g (.inr p) .two,
  fun g r p ↦ @TopologyByExample.OnePointTests.game_preregular X t r g (.inr p) .three,
  fun g r p ↦ @TopologyByExample.OnePointTests.game_preregular X t r g (.inr p) .four⟩
---
## Statement

Let $X$ be [$R_1$](../properties/r1.md),
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and [pseudoradial](../properties/pseudoradial.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

Each compact subset of $X$ has
[compact closure](one-point-alpha-4-pointwise-countable-type-local.md).
A row converging to $\infty$ meets this closed compact set finitely
and hence also meets the original set finitely. Apply the
[compact-finiteness test](one-point-alpha-compact-finite-test.md). $\blacksquare$
