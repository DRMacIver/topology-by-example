---
name: 'All five $\alpha$-properties for weak Hausdorff compactifications of strategically $k$-Menger spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.strategically-k-menger, ~result.weak-hausdorff, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~result.weak-hausdorff, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~result.weak-hausdorff, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~result.weak-hausdorff, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~result.weak-hausdorff, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.game_weakHausdorff
lean_proof: >-
  ⟨fun g w ↦ @TopologyByExample.OnePointTests.game_weakHausdorff X t w (.of_strategy g) .one,
  fun g w ↦ @TopologyByExample.OnePointTests.game_weakHausdorff X t w (.of_strategy g) .half,
  fun g w ↦ @TopologyByExample.OnePointTests.game_weakHausdorff X t w (.of_strategy g) .two,
  fun g w ↦ @TopologyByExample.OnePointTests.game_weakHausdorff X t w (.of_strategy g) .three,
  fun g w ↦ @TopologyByExample.OnePointTests.game_weakHausdorff X t w (.of_strategy g) .four⟩
---
## Statement

Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [weak Hausdorff](../properties/weak-hausdorff.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

Let $S$ be a countably infinite set converging to $\infty$. Every subset
$A\subseteq S\cap X$ is closed in $X$. Indeed, the inclusion of a
discrete copy of $A$ extends continuously over its one-point
compactification by sending the new point to $\infty$. The domain
is compact Hausdorff, so $A\cup\{\infty\}$ is closed in $X^*$.
Thus $S\cap X$ is closed discrete in $X$.

Each compact $K\subseteq X$ meets $S$ in finitely many points.
Removing the closed subset $(S\cap X)\setminus K$ from $X$ gives an
open neighbourhood of $K$ meeting $S$ only in those points. Apply
the [open neighbourhood test](one-point-alpha-open-game-test.md). $\blacksquare$
