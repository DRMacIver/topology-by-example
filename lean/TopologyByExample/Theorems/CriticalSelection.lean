/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionImages
public import TopologyByExample.Theorems.SmallSelection
public import TopologyByExample.Theorems.BaireRealEmbedding

/-!
# The critical real cardinalities for Menger and Hurewicz selection

The least size of a real subspace which is not Hurewicz is the bounding number;
the least size of one which is not Menger is the dominating number. The lower
bounds use countable open subcovers. For the upper bounds, actual extremal
Baire-space families are embedded into the real Cantor set, and their inverse
coordinate maps contradict the continuous-image selection bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- A real copy of an unbounded Baire family is not Hurewicz. -/
theorem not_hurewicz_baireReal_image {F : Set (ℕ → ℕ)} (hF : IsUnbounded F) :
    ¬Hurewicz (baireReal '' F) := by
  intro h
  let e := isEmbedding_baireReal.homeomorphImage F
  have hc : Continuous (fun x : baireReal '' F ↦ (e.symm x).val) :=
    continuous_subtypeVal.comp e.symm.continuous
  have hr : range (fun x : baireReal '' F ↦ (e.symm x).val) = F := by
    change range (Subtype.val ∘ e.symm) = F
    rw [range_comp, e.symm.surjective.range_eq, image_univ, Subtype.range_coe_subtype,
      ofPred_mem_eq]
  have hb := h.isEventuallyBounded_range hc
  rw [hr] at hb
  exact hF hb

/-- A real copy of a dominating Baire family is not Menger. -/
theorem not_menger_baireReal_image {F : Set (ℕ → ℕ)} (hF : IsDominating F) :
    ¬Menger (baireReal '' F) := by
  intro h
  let e := isEmbedding_baireReal.homeomorphImage F
  have hc : Continuous (fun x : baireReal '' F ↦ (e.symm x).val) :=
    continuous_subtypeVal.comp e.symm.continuous
  have hr : range (fun x : baireReal '' F ↦ (e.symm x).val) = F := by
    change range (Subtype.val ∘ e.symm) = F
    rw [range_comp, e.symm.surjective.range_eq, image_univ, Subtype.range_coe_subtype,
      ofPred_mem_eq]
  apply h.not_isDominating_range hc
  rwa [hr]

/-- There is a real subspace of size b which is not Hurewicz. -/
theorem exists_real_not_hurewicz_cardinal_eq :
    ∃ S : Set ℝ, #S = boundingNumber ∧ ¬Hurewicz S := by
  obtain ⟨F, hF, hcard⟩ := exists_unbounded_cardinal_eq
  refine ⟨baireReal '' F, ?_, not_hurewicz_baireReal_image hF⟩
  exact (Cardinal.mk_congr (isEmbedding_baireReal.homeomorphImage F).toEquiv.symm).trans hcard

/-- There is a real subspace of size d which is not Menger. -/
theorem exists_real_not_menger_cardinal_eq :
    ∃ S : Set ℝ, #S = dominatingNumber ∧ ¬Menger S := by
  obtain ⟨F, hF, hcard⟩ := exists_dominating_cardinal_eq
  refine ⟨baireReal '' F, ?_, not_menger_baireReal_image hF⟩
  exact (Cardinal.mk_congr (isEmbedding_baireReal.homeomorphImage F).toEquiv.symm).trans hcard

/-- The critical cardinality of Hurewicz selection for real subspaces. -/
def nonHurewiczReal : Cardinal := sInf {κ | ∃ S : Set ℝ, ¬Hurewicz S ∧ #S = κ}

/-- The critical cardinality of Menger selection for real subspaces. -/
def nonMengerReal : Cardinal := sInf {κ | ∃ S : Set ℝ, ¬Menger S ∧ #S = κ}

/-- The least cardinality of a non-Hurewicz real subspace is b. -/
theorem nonHurewiczReal_eq_boundingNumber : nonHurewiczReal = boundingNumber := by
  unfold nonHurewiczReal
  obtain ⟨S, hcard, hS⟩ := exists_real_not_hurewicz_cardinal_eq
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {κ | ∃ T : Set ℝ, ¬Hurewicz T ∧ #T = κ}) ⟨_, S, hS, hcard⟩).mpr
    rintro κ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (hurewicz_of_cardinal_lt_boundingNumber hlt)

/-- The least cardinality of a non-Menger real subspace is d. -/
theorem nonMengerReal_eq_dominatingNumber : nonMengerReal = dominatingNumber := by
  unfold nonMengerReal
  obtain ⟨S, hcard, hS⟩ := exists_real_not_menger_cardinal_eq
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {κ | ∃ T : Set ℝ, ¬Menger T ∧ #T = κ}) ⟨_, S, hS, hcard⟩).mpr
    rintro κ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (menger_of_cardinal_lt_dominatingNumber hlt)

end TopologyByExample.SelectionPrinciples
