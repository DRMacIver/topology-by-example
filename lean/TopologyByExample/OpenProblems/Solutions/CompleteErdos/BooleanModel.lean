/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A Boolean coordinate model in real ℓ²

Each coordinate takes one of two nonnegative values. Simultaneously flipping the
coordinates on which two sequences differ gives an isometric involution exchanging
the sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open scoped ENNReal

namespace TopologyByExample

/-- The positive value at coordinate `n`, given by its first unpaired index. -/
def BooleanErdosModel.amplitude (n : ℕ) : ℝ :=
  1 / (((Nat.unpair n).1 + 1 : ℕ) : ℝ)

/-- Real square-summable sequences with two allowed values at each coordinate. -/
abbrev BooleanErdosModel :=
  {x : lp (fun _ : ℕ ↦ ℝ) 2 // ∀ n : ℕ, x n = 0 ∨ x n = BooleanErdosModel.amplitude n}

namespace BooleanErdosModel

/-- The two allowed values at each coordinate are distinct. -/
theorem amplitude_pos (n : ℕ) : 0 < amplitude n := by
  unfold amplitude
  positivity

/-- The model is a closed subspace of real ℓ². -/
theorem isClosed_carrier :
    IsClosed {x : lp (fun _ : ℕ ↦ ℝ) 2 | ∀ n : ℕ, x n = 0 ∨ x n = amplitude n} := by
  have hEq : {x : lp (fun _ : ℕ ↦ ℝ) 2 | ∀ n : ℕ, x n = 0 ∨ x n = amplitude n} =
      ⋂ n : ℕ, (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n) ⁻¹' ({0, amplitude n} : Set ℝ) := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_insert_iff, mem_singleton_iff]
    rfl
  rw [hEq]
  exact isClosed_iInter fun n ↦
    ((finite_singleton (amplitude n)).insert 0).isClosed.preimage
      (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous

instance : CompleteSpace BooleanErdosModel := isClosed_carrier.isComplete.completeSpace_coe

/-- Every coordinate evaluation on the model is continuous. -/
theorem continuous_coord (n : ℕ) : Continuous (fun x : BooleanErdosModel ↦ x.val n) :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp continuous_subtypeVal

/-- Every allowed coordinate value is nonnegative. -/
theorem coord_nonneg (x : BooleanErdosModel) (n : ℕ) : 0 ≤ x.val n := by
  rcases x.property n with h | h
  · simp [h]
  · exact h ▸ (amplitude_pos n).le

/-- At a coordinate where two points differ, their values sum to the positive amplitude. -/
theorem add_coords_of_ne {x y : BooleanErdosModel} {n : ℕ}
    (h : x.val n ≠ y.val n) : x.val n + y.val n = amplitude n := by
  rcases x.property n with hx | hx <;> rcases y.property n with hy | hy <;> simp_all

/-- The coordinate formula for the flip. -/
def flipCoord (x y z : BooleanErdosModel) (n : ℕ) : ℝ :=
  if x.val n = y.val n then z.val n else x.val n + y.val n - z.val n

/-- Flip the coordinates where `x` and `y` differ. -/
def flip (x y z : BooleanErdosModel) : BooleanErdosModel := by
  refine ⟨⟨flipCoord x y z, ?_⟩, ?_⟩
  · apply (lp.memℓp (x.val + y.val + z.val)).mono
    intro n
    change ‖flipCoord x y z n‖ ≤ x.val n + y.val n + z.val n
    simp only [flipCoord, Real.norm_eq_abs]
    have hx := coord_nonneg x n
    have hy := coord_nonneg y n
    have hz := coord_nonneg z n
    split_ifs with h
    · rw [abs_of_nonneg hz]
      linarith
    · exact abs_le.2 ⟨by linarith, by linarith⟩
  · intro n
    change flipCoord x y z n = 0 ∨ flipCoord x y z n = amplitude n
    by_cases h : x.val n = y.val n
    · simpa [flipCoord, h] using z.property n
    · simp only [flipCoord, ite_eq_right h, add_coords_of_ne h]
      rcases z.property n with hz | hz <;> simp [hz]

/-- A coordinate on which the two given points agree is unchanged. -/
theorem flip_apply_eq {x y z : BooleanErdosModel} {n : ℕ}
    (h : x.val n = y.val n) : (flip x y z).val n = z.val n := by
  simp [flip, flipCoord, h]

/-- A coordinate on which the two given points differ is reflected. -/
theorem flip_apply_of_ne {x y z : BooleanErdosModel} {n : ℕ}
    (h : x.val n ≠ y.val n) : (flip x y z).val n = x.val n + y.val n - z.val n := by
  simp [flip, flipCoord, h]

/-- Every coordinate flip is an involution. -/
theorem flip_flip (x y z : BooleanErdosModel) : flip x y (flip x y z) = z := by
  apply Subtype.ext (lp.ext (funext fun n ↦ ?_))
  by_cases h : x.val n = y.val n
  · rw [flip_apply_eq h, flip_apply_eq h]
  · rw [flip_apply_of_ne h, flip_apply_of_ne h]
    ring

/-- The flip determined by two points maps the first point to the second. -/
theorem flip_left (x y : BooleanErdosModel) : flip x y x = y := by
  apply Subtype.ext (lp.ext (funext fun n ↦ ?_))
  by_cases h : x.val n = y.val n
  · rw [flip_apply_eq h, h]
  · rw [flip_apply_of_ne h]
    ring

/-- The flip preserves the ℓ² distance. -/
theorem flip_isometry (x y : BooleanErdosModel) : Isometry (flip x y) := by
  apply Isometry.of_dist_eq
  intro a b
  have hnorm (n : ℕ) :
      ‖((flip x y a).val - (flip x y b).val) n‖ = ‖(a.val - b.val) n‖ := by
    simp only [lp.coeFn_sub, Pi.sub_apply, Real.norm_eq_abs]
    by_cases h : x.val n = y.val n
    · rw [flip_apply_eq h, flip_apply_eq h]
    · rw [flip_apply_of_ne h, flip_apply_of_ne h,
        show x.val n + y.val n - a.val n - (x.val n + y.val n - b.val n) =
          -(a.val n - b.val n) by ring, abs_neg]
  simp only [Subtype.dist_eq, dist_eq_norm]
  exact le_antisymm (lp.norm_mono (by norm_num) fun n ↦ (hnorm n).le)
    (lp.norm_mono (by norm_num) fun n ↦ (hnorm n).ge)

/-- The swap between two points is an autohomeomorphism. -/
def flipHomeomorph (x y : BooleanErdosModel) : BooleanErdosModel ≃ₜ BooleanErdosModel where
  toFun := flip x y
  invFun := flip x y
  left_inv := flip_flip x y
  right_inv := flip_flip x y
  continuous_toFun := (flip_isometry x y).continuous
  continuous_invFun := (flip_isometry x y).continuous

/-- Any two points of the Boolean model can be interchanged. -/
theorem bihomogeneousSpace : BihomogeneousSpace BooleanErdosModel :=
  ⟨fun x y ↦ ⟨flipHomeomorph x y, flip_left x y, by
    change flip x y y = x
    exact (congrArg (flip x y) (flip_left x y)).symm.trans (flip_flip x y x)⟩⟩

end BooleanErdosModel
end TopologyByExample
