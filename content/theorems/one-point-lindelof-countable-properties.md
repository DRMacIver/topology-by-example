---
name: 'Countable tightness and radial properties at infinity over a Lindelöf space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.lindelof, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.lindelof, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.lindelof, ~arg1.countably-paracompact, ~arg1.radial, result.radial]
  - [~arg1.lindelof, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.lindelof, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_lindelof
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_lindelof X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_lindelof X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_lindelof X t h).radial (.inl c),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_lindelof X t h).fan .fin (.inl c),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_lindelof X t h).fan .one (.inl c)⟩
---
## Statement

Let $X$ be [Lindelöf](../properties/lindelof.md).
[Countable tightness](../properties/countable-tightness.md) and
[pseudoradiality](../properties/pseudoradial.md) each pass from $X$ to
its [one-point compactification](../operators/one-point-compactification.md)
$X^*$.

If $X$ is [countably paracompact](../properties/countably-paracompact.md),
[radiality](../properties/radial.md) also passes to $X^*$. In this
case, if $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass to $X^*$.

## Proof

Each closed subspace is Lindelöf. If it is countably compact then
any open cover can first be reduced to a countable subcover and
then to a finite one. Thus the
[closed subspace test](one-point-countably-compact-countable-properties.md)
applies, also recovering the
[sequential case](one-point-compactification-sequential-lindelof.md).
$\blacksquare$
