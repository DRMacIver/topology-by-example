/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Compression
public import TopologyByExample.Theorems.SplitLuzin.Hereditary
public import TopologyByExample.Theorems.LuzinHurewicz

/-!
# Compression and Hurewicz selection in every subspace

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open CoverGames

variable {S : Set ℝ} (h : IsLuzinSet S)

include h

theorem hereditarilyLindelof : HereditarilyLindelofSpace (Twin S) :=
  BooleanTrace.Single.hereditarilyLindelof (single h)

theorem classification_all (A : Set (Twin S)) :
    (SmallDiagonal A ↔ (doubled A).Countable) ∧
      (SeparableCompression A ↔ (doubled A).Countable) := by
  have : LindelofSpace A := menger_lindelof (hereditary h A).finite
  exact classification

theorem not_small : ¬ SmallDiagonal (Twin S) := by
  intro hd
  have h' : SmallDiagonal (univ : Set (Twin S)) :=
    SmallDiagonal.of_injective continuous_subtypeVal Subtype.val_injective hd
  have hc := (classification_all h univ).1.mp h'
  exact h.not_countable_type (countable_univ_iff.mp (by simpa [doubled] using hc))

theorem not_projective : ¬ ProjectivelyHurewicz (Twin S) :=
  h.not_projectivelyHurewicz continuous_label (fun s ↦ ⟨⟨s, true⟩, rfl⟩)

/-- Every uncountable subspace maps continuously onto a Luzin set. -/
theorem countable_projective (A : Set (Twin S)) (hp : ProjectivelyHurewicz A) :
    A.Countable := by
  have hc : (real '' A).Countable := by
    by_contra hu
    have hs : real '' A ⊆ S := by
      rintro _ ⟨x, _, rfl⟩
      exact x.label.property
    refine (h.mono hs hu).not_projectivelyHurewicz
      ((continuous_real.comp (continuous_subtypeVal (p := (· ∈ A)))).subtype_mk
        (fun x ↦ mem_image_of_mem real x.property)) ?_ hp
    rintro ⟨_, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩
  exact (fibres (Subtype.val ⁻¹' (real '' A) : Set S)
    (hc.preimage Subtype.val_injective)).mono fun x hx ↦ mem_image_of_mem real hx

end TopologyByExample.SplitLuzin
