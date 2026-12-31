---
name: 'All five $\alpha$-properties at infinity via pseudoradiality and unique sequential limits'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.strategically-k-menger, ~arg1.pseudoradial, ~result.unique-sequential-limits, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~arg1.pseudoradial, ~result.unique-sequential-limits, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~arg1.pseudoradial, ~result.unique-sequential-limits, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~arg1.pseudoradial, ~result.unique-sequential-limits, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~arg1.pseudoradial, ~result.unique-sequential-limits, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.game_pseudo
lean_proof: >-
  ⟨fun g p u ↦ @TopologyByExample.OnePointTests.game_pseudo X t p u (.of_strategy g) .one,
  fun g p u ↦ @TopologyByExample.OnePointTests.game_pseudo X t p u (.of_strategy g) .half,
  fun g p u ↦ @TopologyByExample.OnePointTests.game_pseudo X t p u (.of_strategy g) .two,
  fun g p u ↦ @TopologyByExample.OnePointTests.game_pseudo X t p u (.of_strategy g) .three,
  fun g p u ↦ @TopologyByExample.OnePointTests.game_pseudo X t p u (.of_strategy g) .four⟩
---
## Statement

Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and [pseudoradial](../properties/pseudoradial.md).
Let its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ have [unique sequential limits](../properties/unique-sequential-limits.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

Let $S$ be a countably infinite set converging to $\infty$. Every subset
$A\subseteq S\cap X$ is sequentially closed in $X$. Otherwise a sequence
in $A$ converges to $x\in X\setminus A$. It eventually misses every
finite subset of $A$ because $X^*$ is [$T_1$](unique-sequential-limits-implies-t1.md).
Thus it also converges to $\infty$, a contradiction.

If $A$ were not closed in $X$, pseudoradiality would give a
well-ordered net in $A$ converging to some $x\in X\setminus A$.
By $T_1$ the net eventually avoids each point of $A$. The countably
many cutoffs have no common upper bound, since a term at such a bound
would miss all of $A$. Their successive finite maxima therefore give
a [cofinal sequence](pseudoradial-countable-implies-sequential.md)
of indices, yielding an ordinary sequence in $A$ converging to $x$.
This contradicts sequential closedness.

Thus every such $A$ is closed in $X$. This makes
$S\cap X$ closed discrete, so it meets compact sets finitely. Apply
the [compact-finiteness test](one-point-alpha-compact-finite-test.md). $\blacksquare$
