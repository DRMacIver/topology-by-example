---
name: 'Countable tightness, sequentiality and radial properties at infinity over a $\sigma$-discrete space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.sigma-discrete, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.sigma-discrete, ~arg1.sequential, result.sequential]
  - [~arg1.sigma-discrete, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.sigma-discrete, ~arg1.countably-paracompact, ~arg1.radial, result.radial]
  - [~arg1.sigma-discrete, ~arg1.normal, ~arg1.r0, ~arg1.radial, result.radial]
  - [~arg1.sigma-discrete, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.sigma-discrete, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.sigma-discrete, ~arg1.countably-paracompact, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~arg1.sigma-discrete, ~arg1.normal, ~arg1.r0, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_sigma
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).pseudo,
  fun h c ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).radial (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).radial (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).fan .fin (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).fan .fin (.inr ⟨n, r⟩),
  fun h c ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).fan .one (.inl c),
  fun h n r ↦ (@TopologyByExample.Alpha.transfers_sigma X t h).fan .one (.inr ⟨n, r⟩)⟩
---
## Statement

For a [$\sigma$-discrete](../properties/sigma-discrete.md) space $X$,
[countable tightness](../properties/countable-tightness.md),
[sequentiality](../properties/sequential.md) and
[pseudoradiality](../properties/pseudoradial.md) each pass to its
[one-point compactification](../operators/one-point-compactification.md)
$X^*$.

If $X$ is [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md),
then [radiality](../properties/radial.md) also passes to $X^*$.
Under this extra hypothesis, if $X^*$ has
[$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
each pass to $X^*$.

## Proof

Restrict a countable cover by discrete sets to any countably compact
subspace. The subspace remains $\sigma$-discrete and thus
[is compact](countably-compact-sigma-discrete-imply-compact.md).
The [closed subspace test](one-point-countably-compact-countable-properties.md)
now applies. $\blacksquare$
