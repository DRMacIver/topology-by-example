---
name: The Hurewicz property in all finite powers on co-countable extensions
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.omega-hurewicz, arg1.omega-hurewicz]
  - [~result.omega-hurewicz, arg2.omega-hurewicz]
  - [~arg1.omega-hurewicz, ~arg2.strategically-menger, result.omega-hurewicz]
  - [~arg1.strategically-menger, ~arg2.omega-hurewicz, result.omega-hurewicz]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableExtension.omegaHurewicz_iff
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SelectionPrinciples.OmegaHurewicz.left_of_sum (TopologyByExample.CocountableExtension.omegaHurewicz_iff.mp h),
  fun h ↦ TopologyByExample.SelectionPrinciples.OmegaHurewicz.left_of_sum ((TopologyByExample.SelectionPrinciples.OmegaHurewicz.invariant (Homeomorph.sumComm X Y)).mp (TopologyByExample.CocountableExtension.omegaHurewicz_iff.mp h)),
  fun h k ↦ TopologyByExample.CocountableExtension.omegaHurewicz_iff.mpr (TopologyByExample.SelectionPrinciples.OmegaHurewicz.sum_strategic h k),
  fun h k ↦ TopologyByExample.CocountableExtension.omegaHurewicz_iff.mpr ((TopologyByExample.SelectionPrinciples.OmegaHurewicz.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.SelectionPrinciples.OmegaHurewicz.sum_strategic k h))⟩
---
## Statement

Let $X$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md)
if and only if the [sum](../operators/sum.md) $X\sqcup N$ has it.
In particular, both $X$ and $N$ must have the property. It
suffices that one has the property and the other is
[strategically Menger](../properties/strategically-menger.md).

## Proof

The base together with one copy of $N$ is a closed copy of the sum,
so the forward direction follows from
[inheritance by closed subspaces](omega-hurewicz-inducing-closed-range.md).

Suppose $X\sqcup N$ has the property. It is
[ω-Menger](omega-hurewicz-implies-omega-menger.md), hence
[ω-Lindelöf](omega-menger-implies-omega-lindelof.md), and has
[groupable ω-subcovers](hurewicz-powers-groupable.md).
The [cover game argument](cocountable-extension-cover-games.md) transfers
ω-Menger selection from the sum to the extension. The
[groupability argument](cocountable-extension-groupable.md) uses just
ω-Menger selection and groupable ω-subcovers on the sum to transfer
groupability too. Apply the [groupability criterion](groupable-omega-menger-implies-omega-hurewicz.md).

The assertions about the individual spaces follow from
[reflection to summands](sum-reflects-omega-hurewicz.md) and
[preservation by a strategic summand](sum-strategic-omega-hurewicz.md). $\blacksquare$
