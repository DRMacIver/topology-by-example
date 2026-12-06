/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch04.I4_7

/-!
# Halbeisen 9.S.par_uncountable: the partition number is uncountable

The item states that the partition number `𝔭𝔞𝔯` is uncountable, as a consequence of Halbeisen 4.7 (the
countable-colourings almost homogeneous set proposition, which is a proved item of Chapter 4 and is not restated
here). The statement is the glossary's `partitionNumber`, and "uncountable" is rendered as `Cardinal.aleph0 < κ`,
the convention used throughout Chapter 9. The proof applies Halbeisen 4.7 to a countable family of two-colourings: a witness family of
colourings for `𝔭𝔞𝔯` that were countable would be enumerated, and Halbeisen 4.7 would then produce an infinite
set that is almost homogeneous for all of them, contradicting the witness property.

The item has no hypotheses and no deferred parts. No degenerate-case hypothesis is added and no Cited, Related
Result or Unproved proposition is used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.par_uncountable. The partition number `𝔭𝔞𝔯` is uncountable, that is, strictly greater than
`ℵ₀`. -/
theorem aleph0_lt_partitionNumber : Cardinal.aleph0 < partitionNumber := by
  by_contra hle
  rw [not_lt] at hle
  obtain ⟨P, hP, hPc⟩ := partitionNumber_exists_witness
  have hcount : P.Countable := Cardinal.le_aleph0_iff_set_countable.1 (by rw [hPc]; exact hle)
  have hne : P.Nonempty := by
    obtain ⟨π, hπ, -⟩ := hP Set.univ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_univ⟩)
    exact ⟨π, hπ⟩
  obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
  obtain ⟨H, hHinf, hHall⟩ := exists_infinite_almost_homogeneous_forall (fun _ => 2) (fun _ => 2)
    (fun _ => two_pos) (fun _ => two_pos) (fun k => f k)
  obtain ⟨π, hπP, hnot⟩ := hP H ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩)
  rw [hf] at hπP
  obtain ⟨k, rfl⟩ := hπP
  exact hnot (hHall k)

end Halbeisen
