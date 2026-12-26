/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Envelope
public import TopologyByExample.Theorems.Banach.RadialBounds
import TopologyByExample.Theorems.Banach.Sequence.C0Map

/-!
# Separating coordinates by their excess over the other norms

The positive part of a coordinate norm minus the supremum of all
remaining norms is 2-Lipschitz. At most one coordinate has a positive
excess. Retaining that direction with the excess as its new radius
gives a Lipschitz map to the coefficient space that reads off each
single-coordinate vector correctly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set NormedSpace
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

open Envelope Banach

variable {I E : Type*} [TopologicalSpace I] [NormedAddCommGroup E]

/-- The supremum norm after deleting a coordinate, with the empty supremum set to zero. -/
def normOff (u : C₀(I, E)) (i : I) : ℝ := supZero fun j : {j // j ≠ i} ↦ ‖u j‖

private theorem bdd_normOff (u : C₀(I, E)) (i : I) :
    BddAbove (range fun j : {j // j ≠ i} ↦ ‖u j‖) := by
  refine ⟨‖u‖, ?_⟩
  rintro _ ⟨j, rfl⟩
  exact norm_apply_le u j

/-- Every other coordinate norm is at most the deleted supremum norm. -/
theorem norm_apply_le_normOff (u : C₀(I, E)) {i j : I} (h : j ≠ i) :
    ‖u j‖ ≤ normOff u i := le_supZero (bdd_normOff u i) ⟨j, h⟩

/-- The positive excess of one coordinate norm over all the others. -/
def gap (u : C₀(I, E)) (i : I) : ℝ := max (‖u i‖ - normOff u i) 0

/-- Excess is nonnegative and bounded by the coordinate norm. -/
theorem gap_mem (u : C₀(I, E)) (i : I) : gap u i ∈ Icc 0 ‖u i‖ :=
  ⟨le_max_right _ _, max_le (sub_le_self _ (supZero_nonneg (bdd_normOff u i))) (norm_nonneg _)⟩

/-- A positive excess is unique. -/
theorem gap_unique {u : C₀(I, E)} {i j : I} (hi : 0 < gap u i) (hj : 0 < gap u j) :
    i = j := by
  have h (k : I) (hk : 0 < gap u k) : normOff u k < ‖u k‖ :=
    sub_pos.mp ((lt_max_iff.mp hk).resolve_right (lt_irrefl _))
  by_contra hn
  exact (lt_of_le_of_lt (norm_apply_le_normOff u hn) (h j hj)).not_ge
    ((norm_apply_le_normOff u (Ne.symm hn)).trans (h i hi).le)

/-- Changing the coefficients by distance δ changes each gap by at most 2δ. -/
theorem lipschitz_gap (i : I) : LipschitzWith 2 (fun u : C₀(I, E) ↦ gap u i) := by
  have h (u v : C₀(I, E)) (j : I) : |‖u j‖ - ‖v j‖| ≤ dist u v := by
    rw [← Real.dist_eq]
    exact (lipschitzWith_one_norm.dist_le_mul _ _).trans (by
      simpa using dist_c0_apply_le u v j)
  have h₁ : LipschitzWith 1 (fun u : C₀(I, E) ↦ ‖u i‖) := by
    refine LipschitzWith.of_dist_le_mul fun u v ↦ ?_
    simpa only [Real.dist_eq, NNReal.coe_one, one_mul] using h u v i
  have h₂ : LipschitzWith 1 (fun u : C₀(I, E) ↦ normOff u i) := by
    refine LipschitzWith.of_dist_le_mul fun u v ↦ ?_
    rw [NNReal.coe_one, one_mul]
    exact dist_supZero_le (bdd_normOff u i) (bdd_normOff v i) dist_nonneg fun j ↦ h u v j
  simpa only [gap, one_add_one_eq_two] using (h₁.sub h₂).max_const 0

variable [NormedSpace ℝ E]

/-- Retain the unique dominant coordinate with radius equal to its excess.
When there is no positive excess, return zero. -/
def dominant (u : C₀(I, E)) : E := by
  classical
  exact if h : ∃ i, 0 < gap u i then gap u h.choose • normalize (u h.choose) else 0

/-- Read off the unique dominant term. -/
theorem dominant_of_pos {u : C₀(I, E)} {i : I} (h : 0 < gap u i) :
    dominant u = gap u i • normalize (u i) := by
  classical
  let h' : ∃ j, 0 < gap u j := ⟨i, h⟩
  rw [dominant, dite_eq_left h', gap_unique h'.choose_spec h]

/-- A vector supported on a single coordinate is read off exactly. -/
theorem dominant_of_single (u : C₀(I, E)) (i : I) (h : ∀ j, j ≠ i → u j = 0) :
    dominant u = u i := by
  have h₀ : normOff u i = 0 := le_antisymm
    (supZero_le le_rfl fun j ↦ by rw [h j j.property, norm_zero])
    (supZero_nonneg (bdd_normOff u i))
  have he : gap u i = ‖u i‖ := by rw [gap, h₀, sub_zero, max_eq_left (norm_nonneg _)]
  rcases (norm_nonneg (u i)).eq_or_lt with hz | hz
  · have hn : ¬ ∃ j, 0 < gap u j := by
      rintro ⟨j, hj⟩
      by_cases hji : j = i
      · exact (hj.trans_le (gap_mem _ _).2).ne (hji.symm ▸ hz)
      exact (hj.trans_le (gap_mem _ _).2).ne (by rw [h j hji, norm_zero])
    rw [dominant, dite_eq_right hn, norm_eq_zero.mp hz.symm]
  rw [dominant_of_pos (show 0 < gap u i by rwa [he]), he, norm_smul_normalize]

/-- A common upper bound for the gaps bounds the image norm. -/
theorem norm_dominant_le_of_gap_le {u : C₀(I, E)} {r : ℝ} (hr : 0 ≤ r)
    (h : ∀ i, gap u i ≤ r) : ‖dominant u‖ ≤ r := by
  rw [dominant]
  split
  · rename_i he
    rw [norm_smul, Real.norm_of_nonneg (gap_mem _ _).1]
    exact (mul_le_of_le_one_right (gap_mem _ _).1 (norm_normalize_le_one _)).trans (h _)
  rwa [norm_zero]

/-- The output norm is bounded by the original supremum norm. -/
theorem norm_dominant_le (u : C₀(I, E)) : ‖dominant u‖ ≤ ‖u‖ :=
  norm_dominant_le_of_gap_le (norm_nonneg _) fun i ↦
    (gap_mem u i).2.trans (norm_apply_le u i)

/-- The dominant-coordinate map has Lipschitz constant at most four. -/
theorem lipschitz_dominant : LipschitzWith 4 (dominant (I := I) (E := E)) := by
  have h (u v : C₀(I, E)) (i : I) : |gap u i - gap v i| ≤ 2 * dist u v := by
    simpa only [Real.dist_eq, NNReal.coe_ofNat] using (lipschitz_gap i).dist_le_mul u v
  have hb (u v : C₀(I, E)) (hn : ¬ ∃ i, 0 < gap u i ∧ 0 < gap v i) :
      ‖dominant u‖ ≤ 2 * dist u v := by
    refine norm_dominant_le_of_gap_le (by positivity) fun i ↦ ?_
    rcases (gap_mem u i).1.eq_or_lt with h₀ | h₀
    · rw [← h₀]
      positivity
    have hz : gap v i = 0 := le_antisymm
      (not_lt.mp fun hi ↦ hn ⟨i, h₀, hi⟩) (gap_mem v i).1
    simpa only [hz, sub_zero, abs_of_pos h₀] using h u v i
  refine LipschitzWith.of_dist_le_mul fun u v ↦ ?_
  rw [NNReal.coe_ofNat, show (4 : ℝ) = 2 + 2 by norm_num, add_mul]
  by_cases hn : ∃ i, 0 < gap u i ∧ 0 < gap v i
  · obtain ⟨i, hi, hj⟩ := hn
    rw [dominant_of_pos hi, dominant_of_pos hj]
    exact (dist_smul_normalize_le _ _ _ hi.le (gap_mem u i).2).trans
      (add_le_add (mul_le_mul_of_nonneg_left (dist_c0_apply_le _ _ _) zero_le_two) (h u v i))
  have h' : ‖dominant v‖ ≤ 2 * dist u v := by
    rw [dist_comm]
    exact hb v u fun ⟨i, h₁, h₂⟩ ↦ hn ⟨i, h₂, h₁⟩
  exact (dist_le_norm_add_norm _ _).trans (add_le_add (hb u v hn) h')

end TopologyByExample.BanachCK.C0
