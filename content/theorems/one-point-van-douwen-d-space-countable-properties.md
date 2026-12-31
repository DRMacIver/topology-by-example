---
name: 'Countable tightness, sequentiality and radial properties at infinity over a van Douwen D-space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.van-douwen-d-space, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.van-douwen-d-space, ~arg1.sequential, result.sequential]
  - [~arg1.van-douwen-d-space, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.van-douwen-d-space, ~arg1.countably-paracompact, ~arg1.radial, result.radial]
  - [~arg1.van-douwen-d-space, ~arg1.normal, ~arg1.r0, ~arg1.radial, result.radial]
  - [~arg1.van-douwen-d-space, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.van-douwen-d-space, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.van-douwen-d-space, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~arg1.van-douwen-d-space, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_d
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_d X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_d X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_d X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_d X t h).radial (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_d X t h).radial (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_d X t h).fan .fin (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_d X t h).fan .fin (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_d X t h).fan .one (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_d X t h).fan .one (.inr ⟨n, r⟩)⟩
---
## Statement

Let $X$ be a [van Douwen D-space](../properties/van-douwen-d-space.md).
The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ inherits [countable tightness](../properties/countable-tightness.md),
[sequentiality](../properties/sequential.md) and
[pseudoradiality](../properties/pseudoradial.md) whenever $X$ has the
respective property.

If $X$ is [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md),
then [radiality](../properties/radial.md) also passes to $X^*$. In
this case, if $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md) and
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass from $X$ to $X^*$.

## Proof

Each closed subspace [is a D-space](one-point-van-douwen-d-space-selection.md).
If it is countably compact, any closed discrete kernel is finite, so
the subspace is [compact](van-douwen-d-space-limit-point-compact-implies-compact.md).
Apply the [closed subspace test](one-point-countably-compact-countable-properties.md).
$\blacksquare$
