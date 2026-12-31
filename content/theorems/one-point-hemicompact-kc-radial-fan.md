---
name: 'Radiality and fan tightness at infinity for hemicompact KC spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hemicompact, ~arg1.kc-space, ~arg1.countable-fan-tightness, result.countable-fan-tightness]
  - [~arg1.hemicompact, ~arg1.kc-space, ~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~arg1.hemicompact, ~arg1.kc-space, ~arg1.radial, result.radial]
status: lean
lean: TopologyByExample.OnePointTests.base_kc
lean_proof: >-
  ⟨fun h c ↦ (@TopologyByExample.OnePointTests.base_kc X t h c).fan .fin,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_kc X t h c).fan .one,
  fun h c ↦ (@TopologyByExample.OnePointTests.base_kc X t h c).radial⟩
---
## Statement

Let $X$ be a [hemicompact](../properties/hemicompact.md)
[KC space](../properties/kc-space.md).
Each of [countable fan tightness](../properties/countable-fan-tightness.md),
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
and [radiality](../properties/radial.md) passes from $X$ to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

Every compact subset of $X$ is closed, so the complements of a
countable cofinal family of compact sets form a neighbourhood base
at infinity. Apply the
[countable base test](one-point-countable-base-compact-closure.md).
$\blacksquare$
