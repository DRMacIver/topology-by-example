---
name: 'Countable tightness, sequentiality and radial properties at infinity over a $\Delta$-space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.delta-set-space, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.delta-set-space, ~arg1.sequential, result.sequential]
  - [~arg1.delta-set-space, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.delta-set-space, ~arg1.countably-paracompact, ~arg1.radial, result.radial]
  - [~arg1.delta-set-space, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.delta-set-space, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_delta
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_delta X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_delta X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_delta X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_delta X t h).radial (.inl c),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_delta X t h).fan .fin (.inl c),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_delta X t h).fan .one (.inl c)⟩
---
## Statement

For a [$\Delta$-space](../properties/delta-set-space.md) $X$,
[countable tightness](../properties/countable-tightness.md),
[sequentiality](../properties/sequential.md) and
[pseudoradiality](../properties/pseudoradial.md) each pass to its
[one-point compactification](../operators/one-point-compactification.md)
$X^*$.

If $X$ is [countably paracompact](../properties/countably-paracompact.md),
[radiality](../properties/radial.md) also passes to $X^*$. If in
addition $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass to $X^*$.

## Proof

The $\Delta$ property passes to each subspace by restricting the
open expansions of decreasing sequences of sets. Every countably
compact subspace is therefore [compact](countably-compact-delta-set-space-imply-compact.md).
Apply the [closed subspace test](one-point-countably-compact-countable-properties.md).
$\blacksquare$
