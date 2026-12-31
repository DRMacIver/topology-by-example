---
name: 'Fan tightness in sequential one-point compactifications of $R_1$ spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.r1, ~result.sequential, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.r1, ~result.sequential, ~arg1.normal, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.r1, ~result.sequential, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~arg1.r1, ~result.sequential, ~arg1.normal, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_sequential
lean_proof: >-
  ⟨fun r s c ↦ (@TopologyByExample.Alpha.transfers_sequential X t r s).fan .fin (.inl c),
  fun r s n ↦ (@TopologyByExample.Alpha.transfers_sequential X t r s).fan .fin (.inr ⟨n, let _ := r; inferInstance⟩),
  fun r s c ↦ (@TopologyByExample.Alpha.transfers_sequential X t r s).fan .one (.inl c),
  fun r s n ↦ (@TopologyByExample.Alpha.transfers_sequential X t r s).fan .one (.inr ⟨n, let _ := r; inferInstance⟩)⟩
---
## Statement

Let $X$ be [$R_1$](../properties/r1.md) and either
[countably paracompact](../properties/countably-paracompact.md)
or [normal](../properties/normal.md). Suppose its
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [sequential](../properties/sequential.md) and has
[$\alpha_4$](../properties/alpha-4.md).
Then [countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass from $X$ to $X^*$.

## Proof

Sequentiality of $X^*$ and $R_1$ on $X$ ensure that closed countably
compact subspaces of $X$ [are compact](one-point-r1-sequential-closed-countably-compact.md).
The [closed subspace test](one-point-countably-compact-countable-properties.md)
applies, since $R_1$ implies $R_0$. $\blacksquare$
