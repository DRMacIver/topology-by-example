---
name: 'Selection at infinity for spaces with a $G_\delta$-diagonal under countable paracompactness or normality'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.gdelta-diagonal, ~arg1.countably-paracompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.gdelta-diagonal, ~arg1.normal, ~arg1.r0, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.gdelta-diagonal, ~arg1.countably-paracompact, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
  - [~arg1.gdelta-diagonal, ~arg1.normal, ~arg1.r0, ~arg1.pointwise-countable-type, ~result.alpha-4, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.Alpha.onePoint_diagonal
lean_proof: >-
  ⟨fun h c ↦ (@TopologyByExample.Alpha.onePoint_diagonal X t h (.inl c)).1,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_diagonal X t h (.inr ⟨n, r⟩)).1,
  fun h c ↦ (@TopologyByExample.Alpha.onePoint_diagonal X t h (.inl c)).2,
  fun h n r ↦ (@TopologyByExample.Alpha.onePoint_diagonal X t h (.inr ⟨n, r⟩)).2⟩
---
## Statement

Let $X$ have a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).
Suppose $X$ is either [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
Write $X^*$ for its [one-point compactification](../operators/one-point-compactification.md).

* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), so is $X^*$.
* If $X$ is of [pointwise countable type](../properties/pointwise-countable-type.md)
  and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then $X$ is
  [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each $F\subseteq X$ inherits a $G_\delta$-diagonal by restricting
the defining open sets to $F\times F$. Consequently each countably
compact subset is [compact by Chaber’s theorem](countably-compact-gdelta-diagonal-implies-compact.md).
Apply the [closed subspace test](one-point-countably-compact-cover-test.md).
$\blacksquare$
