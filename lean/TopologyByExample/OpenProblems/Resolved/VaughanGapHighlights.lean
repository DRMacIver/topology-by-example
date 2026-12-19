/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Slices.S5.Conditional
import TopologyByExample.OpenProblems.Resolved.VaughanGap
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Completeness of the highlights study under CH

The example for Vaughan's question supplies the two nonnormal rows. The normal rows
come from the Franklin–Rajagopalan space and its disjoint sum. Together these give
exactly 122 realisable rows under the continuum hypothesis.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

public section

open TopologicalSpace

namespace TopologyByExample.Slices.S5

universe u

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)
include h

/-- The Hausdorff quotient of the example for Vaughan's question and its sum with the two-point
indiscrete space realise the two nonnormal rows under CH. -/
theorem exists_realises_nonNormalOpenRows_of_ch :
    ∀ r ∈ nonNormalOpenRows, ∃ X : TopCat.{0}, Realises X r := by
  obtain ⟨X, t, hr, hs, hf, hc, hn⟩ := VaughanGap.example_of_ch h
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := vaughan_separationQuotient hn
  have hB : Realises (SeparationQuotient X) rowB := realises_rowB h₅ h₆
  simp only [nonNormalOpenRows, List.mem_cons, List.not_mem_nil, or_false]
  rintro r (rfl | rfl)
  · exact ⟨TopCat.of (SeparationQuotient X), hB⟩
  · exact ⟨TopCat.of (SeparationQuotient X ⊕ WithTopology Bool ⊤),
      realises_sum_withTopology_bool_top_rowD hB⟩

/-- Under CH every row satisfying the twenty clauses is realisable in every universe. -/
theorem exists_topCat_realises_iff_consistent_all_of_ch (r : Row 11) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r := by
  by_cases hr : r ∈ nonNormalOpenRows
  · exact ⟨fun ⟨_, hX⟩ ↦ valid.consistent hX, fun _ ↦ exists_realises_of_exists_realises
      (exists_realises_nonNormalOpenRows_of_ch h r hr)⟩
  · exact exists_topCat_realises_iff_consistent_of_ch h hr

/-- Under CH exactly 122 of the 2048 rows are realisable. -/
theorem ncard_setOf_realisable_of_ch :
    {r : Row 11 | ∃ X : TopCat.{u}, Realises X r}.ncard = 122 := by
  have : {r : Row 11 | ∃ X : TopCat.{u}, Realises X r} =
      ↑(Finset.univ.filter fun r : Row 11 ↦ data.Consistent r) := by
    ext r
    simp [exists_topCat_realises_iff_consistent_all_of_ch h]
  rw [this, Set.ncard_coe_finset, Row.card_filter_eq_length, card_consistent]

assert_standard_axioms ncard_setOf_realisable_of_ch

end TopologyByExample.Slices.S5
