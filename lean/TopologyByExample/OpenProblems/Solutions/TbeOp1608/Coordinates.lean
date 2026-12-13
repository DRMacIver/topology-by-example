/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Wave

/-!
# Alternating shears as consecutive coordinates

Each pair of successive coordinates gives a homeomorphism of the plane. A uniformly
bounded discrepancy of coordinates defines a closed equivalence relation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

noncomputable section

/-- The plane, with the product topology and maximum metric. -/
abbrev Plane := ℝ × ℝ

/-- The inverse stretch at step `i`. -/
def scale (i : ℕ) : ℝ := (1 / 128 : ℝ) ^ (i + 1)

/-- All inverse stretches are positive. -/
theorem scale_pos (i : ℕ) : 0 < scale i := by unfold scale; positivity

/-- The inverse stretch at the first step bounds all later ones. -/
theorem scale_bound (i : ℕ) : scale i ≤ 1 / 128 := by
  unfold scale
  rw [pow_succ]
  exact mul_le_of_le_one_left (by norm_num) (pow_le_one₀ (by norm_num) (by norm_num))

/-- The inverse stretches decrease. -/
theorem scale_step (i : ℕ) : scale (i + 1) ≤ scale i := by
  unfold scale
  rw [pow_succ _ (i + 1)]
  exact mul_le_of_le_one_right (by positivity) (by norm_num)

/-- A horizontal shear and stretch followed by exchanging coordinates. -/
def shear (i : ℕ) : Plane ≃ₜ Plane where
  toFun p := (p.2, (p.1 - wave p.2) / scale i)
  invFun q := (wave q.1 + scale i * q.2, q.1)
  left_inv p := by
    have h := (scale_pos i).ne'
    simp [mul_div_cancel₀ _ h]
  right_inv q := by
    have h := (scale_pos i).ne'
    simp [mul_div_cancel_left₀ _ h]
  continuous_toFun := continuous_snd.prodMk
    ((continuous_fst.sub (wave_cont.comp continuous_snd)).div_const _)
  continuous_invFun :=
    ((wave_cont.comp continuous_fst).add (continuous_snd.const_mul _)).prodMk continuous_fst

/-- Consecutive coordinates give a global chart at each stage. -/
def chart : ℕ → Plane ≃ₜ Plane
  | 0 => Homeomorph.refl _
  | n + 1 => (chart n).trans (shear n)

/-- The first coordinate of the `i`th chart. -/
def coord (i : ℕ) (x : Plane) : ℝ := (chart i x).1

/-- Coordinates are continuous. -/
theorem coord_cont (i : ℕ) : Continuous (coord i) := continuous_fst.comp (chart i).continuous

/-- The initial coordinates are the original plane coordinates. -/
theorem coord_zero (x : Plane) : coord 0 x = x.1 := rfl

/-- The second coordinate is the next chart's first coordinate. -/
theorem coord_succ (i : ℕ) (x : Plane) : coord (i + 1) x = (chart i x).2 := rfl

/-- The second initial coordinate is the vertical coordinate. -/
theorem coord_one (x : Plane) : coord 1 x = x.2 := rfl

/-- The reconstruction rule for a preceding coordinate. -/
theorem coord_eq (i : ℕ) (x : Plane) :
    coord i x = wave (coord (i + 1) x) + scale i * coord (i + 2) x := by
  change coord i x = wave (coord (i + 1) x) +
    scale i * ((coord i x - wave (coord (i + 1) x)) / scale i)
  rw [mul_div_cancel₀ _ (scale_pos i).ne']
  ring

/-- Bounds at one index propagate two indices backwards. -/
theorem backward {x y : Plane} (i : ℕ) (h : |coord (i + 2) x - coord (i + 2) y| ≤ 4) :
    |coord i x - coord i y| ≤ 2 := by
  have hu := (abs_le.mp h)
  have hs := scale_pos i
  have hb := scale_bound i
  have hx := wave_mem (coord (i + 1) x)
  have hy := wave_mem (coord (i + 1) y)
  rw [coord_eq i x, coord_eq i y, abs_le]
  constructor <;> nlinarith [hx.1, hx.2, hy.1, hy.2]

/-- Two points are related when all their coordinates stay within two units. -/
def Rel (x y : Plane) : Prop := ∀ i, |coord i x - coord i y| ≤ 2

/-- Slack in the two-step estimate turns bounded discrepancy into an equivalence relation. -/
theorem rel_equivalence : Equivalence Rel where
  refl x i := by simp
  symm h i := by rw [abs_sub_comm]; exact h i
  trans {x y z} hxy hyz i := by
    apply backward
    exact (abs_sub_le _ (coord (i + 2) y) _).trans
      (by linarith [hxy (i + 2), hyz (i + 2)])

/-- It suffices to control a tail of the coordinates. -/
theorem rel_of_tail {x y : Plane} {N : ℕ}
    (h : ∀ i ≥ N, |coord i x - coord i y| ≤ 2) : Rel x y := by
  induction N with
  | zero => exact fun i ↦ h i (Nat.zero_le _)
  | succ n ih =>
    apply ih
    intro i hi
    exact backward i ((h (i + 2) (by omega)).trans (by norm_num))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
