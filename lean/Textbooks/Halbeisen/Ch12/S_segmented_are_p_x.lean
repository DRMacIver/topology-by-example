/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.segmented_are_p_x: the segmented partitions of ω as the partitions P_x

The item records that the set of segmented partitions of ω is exactly the family of partitions `P_x`, where
`x` ranges over the infinite subsets of the positive naturals. The statement is rendered with the glossary
notions `segmentedPartitions`, `segmentPartition`, `omegaDot` and `infSubsets`: the book's `[ω̇]^ω` is
`infSubsets omegaDot`, and the family `{P_x : x ∈ [ω̇]^ω}` is the image of that set under `segmentPartition`.
The standing hypotheses of `P_x` (that `x` is a subset of `ω̇` and is infinite) are carried by the domain
`infSubsets omegaDot`, so no hypothesis on `x` is added.

The book defines `⟨ω⟩^ω` as the set of all segmented partitions of ω; read literally the equation is then
false, since the one-block partition `{ω}` and the two-block partition `{[0, 5), [5, ω)}` are segmented
partitions of ω while every `P_x` has infinitely many blocks. The book's statement omits the condition carried
by the superscript ω (as in `(ω)^ω`) and by its remark that the blocks of a member of `⟨ω⟩^ω` are finite; we
assume it, taking the left-hand side to be the segmented partitions of ω with infinitely many blocks. Requiring
instead that every block be finite gives the same set: an infinite block has no maximum, so every other block
lies below its minimum and there are only finitely many blocks; conversely, finitely many finite blocks cannot
cover ω.

The proof is omitted here and will be supplied later.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.segmented_are_p_x. The segmented partitions of ω with infinitely many blocks are exactly
the partitions `P_x`, for infinite sets `x` of positive naturals. The condition `P.Infinite`
restores the superscript ω of `⟨ω⟩^ω`; see the module docstring. -/
theorem segmentedPartitions_eq_image_segmentPartition :
    {P ∈ segmentedPartitions | P.Infinite} = segmentPartition '' infSubsets omegaDot := by
  sorry

end Halbeisen
