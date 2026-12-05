/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.segmented_blocks_finite: blocks of infinite segmented partitions are finite

The item observes that every block of a segmented partition of `ω` is finite, for the segmented partitions
that the book denotes `⟨ω⟩^ω`. The glossary's `segmentedPartitions` does not itself require infinitely many
blocks, so the statement restores that condition as the hypothesis `P.Infinite`, following the book's
identification `⟨ω⟩^ω = {P_x : x ∈ [ω̇]^ω}`, whose members all have infinitely many blocks. Without it the
claim is false: `{{0}, {1, 2, 3, …}}` is a segmented partition of `ω` with an infinite block. The proof
(not part of this stage) uses that an infinite block admits no greatest element, so every other block lies
below its least element, and only finitely many disjoint nonempty blocks fit there.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 12.S.segmented_blocks_finite. In a segmented partition of `ω` with infinitely many blocks,
every block is a finite set of naturals. The hypothesis `P.Infinite` is the book's superscript `ω` in
`⟨ω⟩^ω`; see the module docstring. -/
theorem segmentedPartition_blocks_finite {P : Set (Set ℕ)} (hP : P ∈ segmentedPartitions)
    (hinf : P.Infinite) : ∀ p ∈ P, p.Finite := by
  sorry

end Halbeisen
