/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.SignedPermutation

/-!
# Axes of spaces with the maximum norm

The order structure is immaterial. We only need detection of the unit
ball by the coordinates, and existence of their unit vectors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Axes

variable {E F ι κ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  {A : Axes E ι} {B : Axes F κ} {T : E ≃ₗᵢ[ℝ] F}

/-- A family of coordinates that detects the closed unit ball. -/
def MaxNorm (A : Axes E ι) : Prop :=
  ∀ x, (∀ i, |A.coord i x| ≤ 1) → ‖x‖ ≤ 1

theorem MaxNorm.erase (hA : A.MaxNorm) (i : ι) {x : E} (hx : ‖x‖ ≤ 1) :
    ‖x - A.coord i x • A.unit i‖ ≤ 1 := by
  apply hA
  intro j
  rw [map_sub, map_smul, smul_eq_mul]
  by_cases h : j = i
  · simp [h, A.self]
  rw [A.other h, mul_zero, sub_zero]
  exact (A.bound j x).trans hx

theorem MaxNorm.add_unit (hA : A.MaxNorm) {i : ι} {x : E}
    (hx : ‖x‖ ≤ 1) (hi : A.coord i x = 0) : ‖A.unit i + x‖ ≤ 1 := by
  apply hA
  intro j
  rw [map_add]
  by_cases h : j = i
  · simp [h, A.self, hi]
  rw [A.other h, zero_add]
  exact (A.bound j x).trans hx

theorem MaxNorm.add_bound (hA : A.MaxNorm) (B : Axes F κ) (T : E ≃ₗᵢ[ℝ] F)
    (i : ι) (j : κ) {x : E} (hx : ‖x‖ ≤ 1) (hi : A.coord i x = 0) :
    |B.coord j (T (A.unit i))| + |B.coord j (T x)| ≤ 1 := by
  have h (y : E) (hy : ‖y‖ ≤ 1) (h₀ : A.coord i y = 0) :
      |B.coord j (T (A.unit i)) + B.coord j (T y)| ≤ 1 := by
    rw [← map_add, ← map_add]
    exact (B.bound _ _).trans ((T.norm_map _).trans_le (hA.add_unit hy h₀))
  have h₁ := abs_le.mp (h x hx hi)
  have h₂ := h (-x) (by rwa [norm_neg]) (by rw [map_neg, hi, neg_zero])
  rw [map_neg, map_neg, abs_le] at h₂
  rcases le_total 0 (B.coord j (T (A.unit i))) with hp | hp <;>
    rcases le_total 0 (B.coord j (T x)) with hq | hq <;>
      simp only [abs_of_nonneg, abs_of_nonpos, hp, hq] <;> linarith

theorem MaxNorm.inverse_entry (hA : A.MaxNorm) {i : ι} {j : κ}
    (hn : B.coord j (T (A.unit i)) ≠ 0) : 1 ≤ |A.coord i (T.symm (B.unit j))| := by
  let w := T.symm (B.unit j)
  have hw : ‖w‖ ≤ 1 := ((T.symm.norm_map _).trans (B.norm_unit j)).le
  have hz : A.coord i (w - A.coord i w • A.unit i) = 0 := by simp [A.self]
  have hb := hA.add_bound B T i j (hA.erase i hw) hz
  have he : T w = B.unit j := T.apply_symm_apply _
  rw [map_sub, he, map_smul, map_sub, B.self, map_smul, smul_eq_mul] at hb
  apply le_of_mul_le_mul_right _ (abs_pos.mpr hn)
  rw [one_mul, ← abs_mul]
  change |B.coord j (T (A.unit i))| ≤ |A.coord i w * B.coord j (T (A.unit i))|
  linarith [le_abs_self (1 - A.coord i w * B.coord j (T (A.unit i))),
    le_abs_self (A.coord i w * B.coord j (T (A.unit i)))]

theorem MaxNorm.preservesAxes (hA : A.MaxNorm) (hB : B.MaxNorm) (T : E ≃ₗᵢ[ℝ] F) :
    PreservesAxes A B T := by
  intro i j hn z hz
  have h₁ := hA.inverse_entry hn
  have h₂ : 1 ≤ |B.coord j (T (A.unit i))| :=
    hB.inverse_entry (T := T.symm) (abs_pos.mp (zero_lt_one.trans_le h₁))
  by_cases he : z = 0
  · simp [he]
  have hp := norm_pos_iff.mpr he
  have hb := hA.add_bound B T i j (x := ‖z‖⁻¹ • z)
    (by rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp), inv_mul_cancel₀ hp.ne'])
    (by rw [map_smul, hz, smul_zero])
  rw [map_smul, map_smul, smul_eq_mul] at hb
  have h₀ : |‖z‖⁻¹ * B.coord j (T z)| ≤ 0 := by linarith
  exact (mul_eq_zero.mp (abs_nonpos_iff.mp h₀)).resolve_left (inv_ne_zero hp.ne')

theorem MaxNorm.signedPermutation (hA : A.MaxNorm) (hB : B.MaxNorm) (T : E ≃ₗᵢ[ℝ] F) :
    SignedPermutation A B T :=
  (hA.preservesAxes hB T).signedPermutation (hB.preservesAxes hA T.symm)

end TopologyByExample.Banach.Axes
