---
name: 'Countable tightness, sequentiality and radial properties at infinity over a submetacompact space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.submetacompact, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.submetacompact, ~arg1.sequential, result.sequential]
  - [~arg1.submetacompact, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.submetacompact, ~arg1.countably-paracompact, ~arg1.radial, result.radial]
  - [~arg1.submetacompact, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.submetacompact, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_submeta
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_submeta X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_submeta X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_submeta X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_submeta X t h).radial (.inl c),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_submeta X t h).fan .fin (.inl c),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_submeta X t h).fan .one (.inl c)⟩
---
## Statement

Let $X$ be [submetacompact](../properties/submetacompact.md), with
[one-point compactification](../operators/one-point-compactification.md)
$X^*$. Then [countable tightness](../properties/countable-tightness.md),
[sequentiality](../properties/sequential.md) and
[pseudoradiality](../properties/pseudoradial.md) each pass from $X$ to $X^*$.

If $X$ is [countably paracompact](../properties/countably-paracompact.md),
[radiality](../properties/radial.md) also passes to $X^*$. In this
case, if $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md) and
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass to $X^*$.

## Proof

Closed subspaces [inherit submetacompactness](one-point-submetacompact-selection.md),
so each countably compact closed subspace is
[compact](countably-compact-submetacompact-implies-compact.md).
Apply the [closed subspace test](one-point-countably-compact-countable-properties.md).
$\blacksquare$
