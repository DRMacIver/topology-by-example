---
name: Strong Fréchet–Urysohn selection at infinity
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.compact, ~arg1.strongly-frechet-urysohn, result.strongly-frechet-urysohn]
  - [~arg1.anticompact, ~arg1.strongly-frechet-urysohn, result.strongly-frechet-urysohn]
  - [~arg1.kc-space, ~arg1.hemicompact, ~arg1.strongly-frechet-urysohn, result.strongly-frechet-urysohn]
  - [~result.strongly-frechet-urysohn, arg1.strongly-frechet-urysohn]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SequenceCompactification.strong (.inl h),
  fun h ↦ TopologyByExample.SequenceCompactification.strong (.inr h),
  fun _ _ ↦ TopologyByExample.SequenceCompactification.strong_hemi,
  TopologyByExample.SequenceCompactification.strong_reflect⟩
status: lean
lean: TopologyByExample.SequenceCompactification.strong
---
## Statement

Let $X$ be [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
Its [one-point compactification](../operators/one-point-compactification.md) is strongly Fréchet–Urysohn whenever
$X$ is [compact](../properties/compact.md), [anticompact](../properties/anticompact.md), or a [hemicompact](../properties/hemicompact.md) [KC](../properties/kc-space.md) space.

Conversely, if the compactification is strongly Fréchet–Urysohn, so is $X$,
without further assumptions.

## Proof

The original space is open, so at an original point intersect each
set with $X$ and select there. This preserves any nesting. In the
hemicompact KC case the added point has a
[countable neighbourhood base](one-point-compactification-countable-character.md).
Take a decreasing base $(V_n)$ and choose the $n$th point in $V_n$
from the $n$th set.

For compact or anticompact $X$ use the characterization by the
[Fréchet–Urysohn property and $\alpha_4$](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
Both properties hold in $X$ and pass to the compactification by the
[Fréchet–Urysohn](one-point-compactification-transfers-frechet-urysohn.md)
and [$\alpha$](one-point-compactification-alpha-properties.md) results.
For the converse use [inheritance by subspaces](strong-frechet-induced.md). $\blacksquare$
