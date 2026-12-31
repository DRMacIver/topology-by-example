---
name: 'Countable tightness, sequentiality and pseudoradiality at infinity with a $G_\delta$-diagonal'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.gdelta-diagonal, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.gdelta-diagonal, ~arg1.sequential, result.sequential]
  - [~arg1.gdelta-diagonal, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.gdelta-diagonal, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.gdelta-diagonal, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.gdelta-diagonal, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~arg1.gdelta-diagonal, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_diagonal
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_diagonal X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_diagonal X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_diagonal X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_diagonal X t h).fan .fin (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_diagonal X t h).fan .fin (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_diagonal X t h).fan .one (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_diagonal X t h).fan .one (.inr ⟨n, r⟩)⟩
---
## Statement

Let $X$ have a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md).
[Countable tightness](../properties/countable-tightness.md),
[sequentiality](../properties/sequential.md) and
[pseudoradiality](../properties/pseudoradial.md) each pass from $X$ to
its [one-point compactification](../operators/one-point-compactification.md)
$X^*$.

Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
If $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass to $X^*$.

## Proof

Each countably compact subspace has a $G_\delta$-diagonal, by
restriction, so is [compact by Chaber’s theorem](countably-compact-gdelta-diagonal-implies-compact.md).
Apply the [closed subspace test](one-point-countably-compact-countable-properties.md).
$\blacksquare$
