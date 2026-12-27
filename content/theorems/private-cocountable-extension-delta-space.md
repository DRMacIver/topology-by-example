---
name: The Gerlits–Nagy δ property on private co-countable extensions
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.delta-space, arg1.delta-space]
  - [~result.delta-space, arg2.delta-space]
  - [~arg1.delta-space, ~arg2.strategically-rothberger, result.delta-space]
  - [~arg1.strategically-rothberger, ~arg2.delta-space, result.delta-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.delta_iff
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.left_of_sum (TopologyByExample.PrivateCocountableExtension.delta_iff.mp h),
  fun h ↦ TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.left_of_sum ((TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.invariant (Homeomorph.sumComm X Y)).mp (TopologyByExample.PrivateCocountableExtension.delta_iff.mp h)),
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.delta_iff.mpr (TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.sum_strategic h k),
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.delta_iff.mpr ((TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.sum_strategic k h))⟩
---
## Statement

Let $X$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ has [the Gerlits–Nagy δ property](../properties/delta-space.md)
if and only if the [sum](../operators/sum.md) $X\sqcup N$ has it.
In particular, both $X$ and $N$ must have the property. It
suffices that one has the property and the other is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The base together with one copy of $N$ is a closed copy of the sum,
so the forward direction follows from
[inheritance by closed subspaces](delta-space-inducing-closed-range.md).

Conversely, if the sum has the property, so does
[the extension with free copies](cocountable-extension-delta-space.md).
Removing the free copies, an open union, leaves a closed copy of $P(X,N)$.
Apply the same closed subspace theorem.

The assertions about the individual spaces follow from
[reflection to summands](sum-reflects-delta-space.md) and
[preservation by a strategic summand](sum-strategic-delta-space.md). $\blacksquare$
