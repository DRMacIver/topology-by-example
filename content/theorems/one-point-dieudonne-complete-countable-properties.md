---
name: 'Countable tightness, sequentiality and radial properties at infinity over a Dieudonné complete space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.dieudonne-complete, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.dieudonne-complete, ~arg1.sequential, result.sequential]
  - [~arg1.dieudonne-complete, ~arg1.pseudoradial, result.pseudoradial]
  - [~arg1.dieudonne-complete, ~arg1.radial, result.radial]
  - [~arg1.dieudonne-complete, ~result.alpha-4, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.dieudonne-complete, ~result.alpha-4, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.Alpha.transfers_dieudonne
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.Alpha.transfers_dieudonne X t h).tight,
  fun h ↦ (@TopologyByExample.Alpha.transfers_dieudonne X t h).sequential,
  fun h ↦ (@TopologyByExample.Alpha.transfers_dieudonne X t h).pseudo,
  fun h ↦ @TopologyByExample.Alpha.radial_dieudonne X t h,
  fun h ↦ @TopologyByExample.Alpha.fan_dieudonne X t h .fin,
  fun h ↦ @TopologyByExample.Alpha.fan_dieudonne X t h .one⟩
---
## Statement

Let $X$ be [Dieudonné complete](../properties/dieudonne-complete.md).
[Countable tightness](../properties/countable-tightness.md),
[sequentiality](../properties/sequential.md),
[pseudoradiality](../properties/pseudoradial.md) and
[radiality](../properties/radial.md) each pass from $X$ to its
[one-point compactification](../operators/one-point-compactification.md)
$X^*$.

If $X^*$ has [$\alpha_4$](../properties/alpha-4.md), then
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
also pass to $X^*$.

## Proof

A compatible complete uniformity restricts to a complete uniformity on
every closed subspace. Thus each countably compact closed subspace is
[compact](countably-compact-dieudonne-complete-implies-compact.md).
The [closed subspace test](one-point-countably-compact-countable-properties.md)
gives the first three assertions.

For radiality and the two fan properties, only $\infty$ needs checking.
The [complete uniformity argument](one-point-dieudonne-complete-frechet.md)
gives an ordinary sequence converging to $\infty$ from any set having
it in its closure. This proves radiality there. For a sequence of
such sets take one converging sequence from each, then use the
[$\alpha_4$ diagonal](alpha-4-subsequence-diagonal.md) to select terms from
infinitely many of these sequences. Choosing arbitrary points from the
remaining sets gives
the required selection for either fan property. $\blacksquare$
