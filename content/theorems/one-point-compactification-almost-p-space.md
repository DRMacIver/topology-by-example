---
name: 'The almost P property and one-point compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.almost-p-space, arg1.almost-p-space]
  - [~arg1.almost-p-space, ~arg1.compact, result.almost-p-space]
  - [~arg1.almost-p-space, arg1.sigma-compact, result.almost-p-space]
  - [~result.almost-p-space, ~arg1.kc-space, ~arg1.sigma-compact, arg1.compact]
status: lean
lean: TopologyByExample.AlmostPSpace.onePoint_iff
lean_proof: >-
  ⟨TopologyByExample.AlmostPSpace.of_onePoint,
  TopologyByExample.AlmostPSpace.onePoint_of_compact,
  fun h ↦ or_iff_not_imp_left.mpr (TopologyByExample.AlmostPSpace.onePoint_of_not_sigmaCompact h),
  TopologyByExample.AlmostPSpace.compact_of_onePoint⟩
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
is an [almost P-space](../properties/almost-p-space.md), then $X$ is
an almost P-space. Conversely, for an almost P-space $X$ it suffices
that $X$ be [compact](../properties/compact.md) or fail to be
[σ-compact](../properties/sigma-compact.md). This disjunction is
necessary as well when $X$ is [KC](../properties/kc-space.md).

## Proof

By the [criterion at infinity](almost-p-space-one-point-criterion.md)
the only obstruction beyond the almost P property of $X$ is a nonisolated
$G_\delta$ point at infinity. Compactness makes $\infty$ isolated.
Failure of σ-compactness rules out a $G_\delta$ singleton at infinity
by the [closed compact cover criterion](one-point-compactification-gdelta-at-infinity.md).
For KC spaces, [σ-compactness gives such a singleton](one-point-compactification-kc-gdelta-at-infinity.md),
so compactness is then necessary. $\blacksquare$
