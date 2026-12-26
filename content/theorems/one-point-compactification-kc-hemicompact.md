---
name: First countability of the compactification of a KC space
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.kc-space, ~arg1.first-countable, ~arg1.hemicompact, result.first-countable]
  - [~arg1.kc-space, ~result.first-countable, arg1.hemicompact]
lean_proof: >-
  ⟨fun _ h k ↦ TopologyByExample.SequenceCompactification.first_iff.mpr ⟨h, k⟩,
  fun _ h ↦ (TopologyByExample.SequenceCompactification.first_iff.mp h).2⟩
status: lean
lean: TopologyByExample.SequenceCompactification.first_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a [KC](../properties/kc-space.md) space $X$ is
[first countable](../properties/first-countable.md) if and only if $X$ is first countable and [hemicompact](../properties/hemicompact.md).

## Proof

The original space is an open subspace, so local bases there work in
the compactification. Conversely a local base restricts to one in the
subspace. At the added point apply the
[countable character criterion](one-point-compactification-countable-character.md). $\blacksquare$
