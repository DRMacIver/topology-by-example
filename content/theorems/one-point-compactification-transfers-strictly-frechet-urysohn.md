---
name: Strict Fréchet–Urysohn selection at infinity
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.compact, ~arg1.strictly-frechet-urysohn, result.strictly-frechet-urysohn]
  - [~arg1.anticompact, ~arg1.strictly-frechet-urysohn, result.strictly-frechet-urysohn]
  - [~arg1.kc-space, ~arg1.hemicompact, ~arg1.strictly-frechet-urysohn, result.strictly-frechet-urysohn]
  - [~result.strictly-frechet-urysohn, arg1.strictly-frechet-urysohn]
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SequenceCompactification.strict (.inl h),
  fun h ↦ TopologyByExample.SequenceCompactification.strict (.inr h),
  fun _ _ ↦ TopologyByExample.SequenceCompactification.strict_hemi,
  TopologyByExample.SequenceCompactification.strict_reflect⟩
status: lean
lean: TopologyByExample.SequenceCompactification.strict
---
## Statement

Let $X$ be [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).
Its [one-point compactification](../operators/one-point-compactification.md) is strictly Fréchet–Urysohn whenever
$X$ is [compact](../properties/compact.md), [anticompact](../properties/anticompact.md), or a [hemicompact](../properties/hemicompact.md) [KC](../properties/kc-space.md) space.

Conversely, if the compactification is strictly Fréchet–Urysohn, so is $X$,
without further assumptions.

## Proof

The original space is open, so at an original point intersect each
set with $X$ and select there. This preserves any nesting. In the
hemicompact KC case the added point has a
[countable neighbourhood base](one-point-compactification-countable-character.md).
Take a decreasing base $(V_n)$ and choose the $n$th point in $V_n$
from the $n$th set.

For compact or anticompact $X$ use the characterization by the
[Fréchet–Urysohn property and $\alpha_2$](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
Both properties hold in $X$ and pass to the compactification by the
[Fréchet–Urysohn](one-point-compactification-transfers-frechet-urysohn.md)
and [$\alpha$](one-point-compactification-alpha-properties.md) results.
For the converse use [inheritance by subspaces](strict-frechet-induced.md). $\blacksquare$
