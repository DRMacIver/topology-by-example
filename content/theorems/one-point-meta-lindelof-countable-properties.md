---
name: 'Countable tightness, sequentiality and radial properties at infinity over a meta-Lindelöf space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.meta-lindelof, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.meta-lindelof, ~arg1.sequential, result.sequential]
  - [~arg1.meta-lindelof, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.meta-lindelof, ~arg1.countably-paracompact, ~arg1.radial, result.radial]
  - [~arg1.meta-lindelof, ~arg1.normal, ~arg1.r0, ~arg1.radial, result.radial]
  - [~arg1.meta-lindelof, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.meta-lindelof, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.meta-lindelof, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~arg1.meta-lindelof, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_meta
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_meta X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_meta X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_meta X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_meta X t h).radial (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_meta X t h).radial (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_meta X t h).fan .fin (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_meta X t h).fan .fin (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_meta X t h).fan .one (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_meta X t h).fan .one (.inr ⟨n, r⟩)⟩
---
## Statement

Let $X$ be [meta-Lindelöf](../properties/meta-lindelof.md), with
[one-point compactification](../operators/one-point-compactification.md)
$X^*$. Then [countable tightness](../properties/countable-tightness.md),
[sequentiality](../properties/sequential.md) and
[pseudoradiality](../properties/pseudoradial.md) each pass from $X$ to $X^*$.

Suppose further that $X$ is [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
Then [radiality](../properties/radial.md) passes to $X^*$. If $X^*$ also
has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md) and
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass to $X^*$.

## Proof

Closed subspaces [inherit the meta-Lindelöf property](one-point-meta-lindelof-selection.md)
and so are [compact](countably-compact-meta-lindelof-implies-compact.md) whenever
they are countably compact. The
[closed subspace test](one-point-countably-compact-countable-properties.md)
gives the assertions. $\blacksquare$
