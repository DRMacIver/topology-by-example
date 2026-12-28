---
name: The Gerlits–Nagy δ property on co-countable extensions
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.delta-space, arg1.delta-space]
  - [~result.delta-space, arg2.delta-space]
  - [~arg1.delta-space, ~arg2.strategically-rothberger, result.delta-space]
  - [~arg1.strategically-rothberger, ~arg2.delta-space, result.delta-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableExtension.delta_iff
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.left_of_sum (TopologyByExample.CocountableExtension.delta_iff.mp h),
  fun h ↦ TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.left_of_sum ((TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.invariant (Homeomorph.sumComm X Y)).mp (TopologyByExample.CocountableExtension.delta_iff.mp h)),
  fun h k ↦ TopologyByExample.CocountableExtension.delta_iff.mpr (TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.sum_strategic h k),
  fun h k ↦ TopologyByExample.CocountableExtension.delta_iff.mpr ((TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.sum_strategic k h))⟩
---
## Statement

Let $X$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ has [the Gerlits–Nagy δ property](../properties/delta-space.md)
if and only if the [sum](../operators/sum.md) $X\sqcup N$ has it.
In particular, both $X$ and $N$ must have the property. It
suffices that one has the property and the other is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The base together with one copy of $N$ is a closed copy of the sum,
so the forward direction follows from
[inheritance by closed subspaces](delta-space-inducing-closed-range.md).

Suppose $S=X\sqcup N$ has the δ property. It is
[ω-Lindelöf](gerlits-nagy-delta-omega-lindelof.md). For an open
$\omega$-cover $\mathcal U$ of the extension take the
[test map](cocountable-extension-omega-test.md) into $S\times\mathbb N$.
That product [has the δ property](product-countable-delta-space.md).
Let $\mathcal L$ contain $\mathcal U$ and be closed under lower limits.
The subsets of the product whose preimages are contained in some member
of $\mathcal L$ include the test cover and are closed under lower limits.
Indeed, preimages commute with lower limits and enlarging each term only
enlarges the lower limit. Thus the whole product belongs to this family,
so the whole extension belongs to $\mathcal L$.

The assertions about the individual spaces follow from
[reflection to summands](sum-reflects-delta-space.md) and
[preservation by a strategic summand](sum-strategic-delta-space.md). $\blacksquare$
