---
name: Fréchet–Urysohn selection at infinity
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.compact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.anticompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.kc-space, ~arg1.hemicompact, ~arg1.frechet-urysohn, result.frechet-urysohn]
lean_proof: >-
  ⟨fun h _ ↦ TopologyByExample.SequenceCompactification.frechet (.inl h),
  fun h _ ↦ TopologyByExample.SequenceCompactification.frechet (.inr h),
  fun _ _ _ ↦ TopologyByExample.SequenceCompactification.frechet_hemi⟩
status: lean
lean: TopologyByExample.SequenceCompactification.frechet
---
## Statement

Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md).
Its [one-point compactification](../operators/one-point-compactification.md) is Fréchet–Urysohn whenever
$X$ is [compact](../properties/compact.md), [anticompact](../properties/anticompact.md), or a [hemicompact](../properties/hemicompact.md) [KC](../properties/kc-space.md) space.

## Proof

The original space is open, so at an original point use the trace
of the given set on $X$. It remains to obtain sequences converging to
the added point $p$.

For compact $X$ the point $p$ is isolated and a constant sequence
suffices. For anticompact $X$ the neighbourhoods of $p$ are cofinite.
From an infinite set choose distinct points, which then converge to $p$.
If $p$ lies in the closure of a finite set, it lies in the closure of a
singleton from that set, giving a constant sequence.

In the hemicompact KC case, $p$ has a
[countable neighbourhood base](one-point-compactification-countable-character.md).
Choose a point of the given set in each member of a decreasing base. $\blacksquare$
