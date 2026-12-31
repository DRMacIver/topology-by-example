---
name: 'The $\alpha$-properties at infinity for countably paracompact spaces with a $k$-Menger strategy'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.k1-space, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.k1-space, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.k1-space, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.k1-space, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.k1-space, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.pseudoradial, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.pseudoradial, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.pseudoradial, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.pseudoradial, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~arg1.countably-paracompact, ~arg1.pseudoradial, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.game_paracompact
lean_proof: >-
  ⟨fun g c q ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inl q) .one,
  fun g c q ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inl q) .half,
  fun g c q ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inl q) .two,
  fun g c q ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inl q) .three,
  fun g c q ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inl q) .four,
  fun g c p ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inr p) .one,
  fun g c p ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inr p) .half,
  fun g c p ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inr p) .two,
  fun g c p ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inr p) .three,
  fun g c p ↦ @TopologyByExample.OnePointTests.game_paracompact X t c g (.inr p) .four⟩
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md)
and [countably paracompact](../properties/countably-paracompact.md).
Suppose $X$ is a [$k_1$-space](../properties/k1-space.md) or
[pseudoradial](../properties/pseudoradial.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

The strategy makes $X$ [$k$-Menger](strategically-k-menger-implies-k-menger.md),
hence [$k$-Lindelöf](k-menger-implies-k-lindelof.md) and
[Lindelöf](k-lindelof-implies-lindelof.md). Each compact set has
[countably compact closure](countably-paracompact-compact-closure-countably-compact.md).
This closure is Lindelöf, hence [compact](lindelof-countably-compact-implies-compact.md).
A row converging to $\infty$ meets that closure finitely, so it meets
the original compact set finitely too. The
[compact-finiteness test](one-point-alpha-compact-finite-test.md) applies. $\blacksquare$
