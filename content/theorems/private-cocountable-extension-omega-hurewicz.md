---
name: The Hurewicz property in all finite powers on private co-countable extensions
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.omega-hurewicz, arg1.omega-hurewicz]
  - [~result.omega-hurewicz, arg2.omega-hurewicz]
  - [~arg1.omega-hurewicz, ~arg2.strategically-menger, result.omega-hurewicz]
  - [~arg1.strategically-menger, ~arg2.omega-hurewicz, result.omega-hurewicz]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.omegaHurewicz_iff
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SelectionPrinciples.OmegaHurewicz.left_of_sum (TopologyByExample.PrivateCocountableExtension.omegaHurewicz_iff.mp h),
  fun h ↦ TopologyByExample.SelectionPrinciples.OmegaHurewicz.left_of_sum ((TopologyByExample.SelectionPrinciples.OmegaHurewicz.invariant (Homeomorph.sumComm X Y)).mp (TopologyByExample.PrivateCocountableExtension.omegaHurewicz_iff.mp h)),
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.omegaHurewicz_iff.mpr (TopologyByExample.SelectionPrinciples.OmegaHurewicz.sum_strategic h k),
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.omegaHurewicz_iff.mpr ((TopologyByExample.SelectionPrinciples.OmegaHurewicz.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.SelectionPrinciples.OmegaHurewicz.sum_strategic k h))⟩
---
## Statement

Let $X$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md)
if and only if the [sum](../operators/sum.md) $X\sqcup N$ has it.
In particular, both $X$ and $N$ must have the property. It
suffices that one has the property and the other is
[strategically Menger](../properties/strategically-menger.md).

## Proof

The base together with one copy of $N$ is a closed copy of the sum,
so the forward direction follows from
[inheritance by closed subspaces](omega-hurewicz-inducing-closed-range.md).

Conversely, if the sum has the property, so does
[the extension with free copies](cocountable-extension-omega-hurewicz.md).
Removing the free copies, an open union, leaves a closed copy of $P(X,N)$.
Apply the same closed subspace theorem.

The assertions about the individual spaces follow from
[reflection to summands](sum-reflects-omega-hurewicz.md) and
[preservation by a strategic summand](sum-strategic-omega-hurewicz.md). $\blacksquare$
