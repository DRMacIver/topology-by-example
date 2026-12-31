---
name: 'Sequentiality, pseudoradiality and fan tightness in strongly KC one-point compactifications'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.strongly-kc, ~arg1.sequential, result.sequential]
  - [~result.strongly-kc, ~arg1.pseudoradial, result.pseudoradial]
  - [~result.strongly-kc, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~result.strongly-kc, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~result.strongly-kc, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~result.strongly-kc, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_strongKC
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_strongKC X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_strongKC X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_strongKC X t h).fan .fin (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_strongKC X t h).fan .fin (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_strongKC X t h).fan .one (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_strongKC X t h).fan .one (.inr ⟨n, r⟩)⟩
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ of $X$ is [strongly KC](../properties/strongly-kc.md).
[Sequentiality](../properties/sequential.md) and
[pseudoradiality](../properties/pseudoradial.md) each pass from $X$ to $X^*$.

If $X$ is [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md),
and $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
also pass to $X^*$.

## Proof

Any countably compact subset of $X$ is countably compact in $X^*$.
It is therefore closed in $X^*$ and hence compact. This gives the
hypothesis of the [closed subspace test](one-point-countably-compact-countable-properties.md).
$\blacksquare$
