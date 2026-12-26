/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.PeriodicFour.Split
public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Weighted rearrangements of periodic sequences

A weight with fourth power equal to a positive integer can compensate
for an exact change in the multiplicity of a row. Regrouping the rows
accordingly gives a similarity of the entire space of periodic sequences.
This produces linear isometries taking the constant unit vector to
normalized periodic patterns with nonzero integer entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.Banach.PeriodicFour

variable {n M : ℕ} {m : Fin n → ℕ} {w : Fin n → ℝ}

section

variable (hn : 0 < n) (hM : 0 < M) (hm : ∀ i, 0 < m i)
  (e : (Σ i, Fin (m i)) ≃ Fin M) (hw : ∀ i, w i ≠ 0)

/-- Split the input into `M` rows and divide them into `n` groups of
sizes `m i`. Within each group interleave the rows, multiply by the
chosen weight and then interleave the `n` groups. -/
def regroup : PeriodicFour ≃ₗ[ℝ] PeriodicFour :=
  (split hM).trans <|
    (LinearEquiv.piCongrLeft' ℝ (fun _ ↦ PeriodicFour) e.symm).trans <|
    (LinearEquiv.piCurry ℝ (fun i (_ : Fin (m i)) ↦ PeriodicFour)).trans <|
    (LinearEquiv.piCongrRight fun i ↦ (split (hm i)).symm.trans
      (LinearEquiv.smulOfNeZero ℝ PeriodicFour (w i) (hw i))).trans (split hn).symm

theorem split_regroup (x : PeriodicFour) (i : Fin n) :
    split hn (regroup hn hM hm e hw x) i =
      w i • (split (hm i)).symm (fun j ↦ split hM x (e ⟨i, j⟩)) := by
  unfold regroup
  simp only [LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply]
  rfl

theorem regroup_one : regroup hn hM hm e hw (const 1) = pattern hn w := by
  apply (split hn).injective
  funext i
  rw [split_regroup, split_eq_const hn (periodic_pattern hn w), pattern_apply]
  have h : (fun j ↦ split hM (const 1) (e ⟨i, j⟩)) = split (hm i) (const 1) := rfl
  rw [h, LinearEquiv.symm_apply_apply]
  ext k
  simp

/-- Fourth-power scaling law of a weighted rearrangement. -/
theorem norm_regroup_pow (hw' : ∀ i, w i ^ 4 = (m i : ℝ)) (x : PeriodicFour) :
    (n : ℝ) * ‖regroup hn hM hm e hw x‖ ^ 4 = M * ‖x‖ ^ 4 := by
  rw [← sum_norm_split hn, ← sum_norm_split hM,
    ← Equiv.sum_comp e (fun i ↦ ‖split hM x i‖ ^ 4), Fintype.sum_sigma]
  refine sum_congr rfl fun i _ ↦ ?_
  rw [split_regroup, norm_smul, mul_pow, Real.norm_eq_abs,
    Even.pow_abs (by decide : Even 4), hw', mul_norm_interleave]

end

/-- Unit-normalized periodic patterns with positive integral fourth
powers lie in the linear isometry orbit of the constant unit vector. -/
theorem exists_isometry_of_fourth_pow (hn : 0 < n) (hm : ∀ i, 0 < m i)
    (hw : ∀ i, w i ^ 4 = (m i : ℝ)) :
    ∃ e : PeriodicFour ≃ₗᵢ[ℝ] PeriodicFour,
      e (const 1) = NormedSpace.normalize (pattern hn w) := by
  let M := ∑ i, m i
  have hM : 0 < M := sum_pos (fun i _ ↦ hm i) ⟨⟨0, hn⟩, mem_univ _⟩
  let e : (Σ i, Fin (m i)) ≃ Fin M := Fintype.equivFinOfCardEq (by
    simp [M, Fintype.card_sigma])
  have hw₀ (i : Fin n) : w i ≠ 0 := by
    have hp : 0 < w i ^ 4 := by rw [hw]; exact_mod_cast hm i
    exact fun h ↦ by simp [h] at hp
  let T := regroup hn hM hm e hw₀
  have hT : T (const 1) = pattern hn w := regroup_one hn hM hm e hw₀
  have hscale (x : PeriodicFour) : (n : ℝ) * ‖T x‖ ^ 4 = M * ‖x‖ ^ 4 :=
    norm_regroup_pow hn hM hm e hw₀ hw x
  have hone : (n : ℝ) * ‖pattern hn w‖ ^ 4 = M := by
    simpa only [hT, norm_const, abs_one, one_pow, mul_one] using hscale (const 1)
  have hp : 0 < ‖pattern hn w‖ := by
    by_contra! h
    have hz := le_antisymm h (norm_nonneg _)
    rw [hz, zero_pow (by decide : 4 ≠ 0), mul_zero] at hone
    exact (show 0 < (M : ℝ) by positivity).ne hone
  have hnorm (x : PeriodicFour) : ‖T x‖ = ‖pattern hn w‖ * ‖x‖ := by
    apply (pow_left_inj₀ (norm_nonneg _) (by positivity) (by decide : 4 ≠ 0)).mp
    apply mul_left_cancel₀ (show (n : ℝ) ≠ 0 by positivity)
    rw [hscale, mul_pow, ← mul_assoc, hone]
  let L := T.trans (LinearEquiv.smulOfNeZero ℝ PeriodicFour ‖pattern hn w‖⁻¹
    (inv_ne_zero hp.ne'))
  have hL (x : PeriodicFour) : L x = ‖pattern hn w‖⁻¹ • T x := rfl
  have hnormL (x : PeriodicFour) : ‖L x‖ = ‖x‖ := by
    rw [hL, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp), hnorm,
      inv_mul_cancel_left₀ hp.ne']
  refine ⟨⟨L, hnormL⟩, ?_⟩
  change L (const 1) = _
  rw [hL, hT, NormedSpace.normalize]

/-- Normalized nonzero integer patterns arise from isometries. -/
theorem exists_isometry_of_int (hn : 0 < n) {v : Fin n → ℤ} (hv : ∀ i, v i ≠ 0) :
    ∃ e : PeriodicFour ≃ₗᵢ[ℝ] PeriodicFour,
      e (const 1) = NormedSpace.normalize (pattern hn (fun i ↦ v i)) := by
  apply exists_isometry_of_fourth_pow (m := fun i ↦ (v i).natAbs ^ 4) hn
  · exact fun i ↦ pow_pos (Int.natAbs_pos.mpr (hv i)) _
  intro i
  rw [Nat.cast_pow, Nat.cast_natAbs, Int.cast_abs, Even.pow_abs (by decide : Even 4)]

/-- Normalizing removes the common denominator of a rational pattern. -/
theorem exists_isometry_of_rat (hn : 0 < n) {q : Fin n → ℚ} (hq : ∀ i, q i ≠ 0) :
    ∃ e : PeriodicFour ≃ₗᵢ[ℝ] PeriodicFour,
      e (const 1) = NormedSpace.normalize (pattern hn (fun i ↦ q i)) := by
  let D := ∏ i, (q i).den
  have hD : 0 < D := prod_pos fun i _ ↦ (q i).den_pos
  have hD' : 0 < (D : ℝ) := by positivity
  have h (i : Fin n) : ∃ v : ℤ, (v : ℝ) = D * (q i : ℝ) := by
    obtain ⟨a, ha⟩ : (q i).den ∣ D := dvd_prod_of_mem (fun j ↦ (q j).den) (mem_univ i)
    refine ⟨a * (q i).num, ?_⟩
    have hd : ((q i).den : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (q i).den_pos.ne'
    rw [ha, Rat.cast_def, Nat.cast_mul, Int.cast_mul, Int.cast_natCast]
    field_simp
  choose v hv using h
  have hv₀ (i : Fin n) : v i ≠ 0 := by
    have hne : (v i : ℝ) ≠ 0 := by rw [hv]; exact mul_ne_zero hD'.ne' (by exact_mod_cast hq i)
    exact fun h ↦ hne (by rw [h, Int.cast_zero])
  obtain ⟨e, he⟩ := exists_isometry_of_int hn hv₀
  have hw : pattern hn (fun i ↦ (v i : ℝ)) = (D : ℝ) • pattern hn (fun i ↦ q i) := by
    ext k
    exact hv _
  exact ⟨e, by rw [he, hw, NormedSpace.normalize_smul_of_pos hD']⟩

end TopologyByExample.Banach.PeriodicFour
