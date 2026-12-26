/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCharts

/-!
# Moving the boundary of a Prüfer surface into the interior

Use the two nonnegative factors of y whose difference is 1 − 2t − y.
They vary continuously even when y is zero. Changing the slope by one
factor and taking the other as height preserves the horizontal coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace
open OpenProblems.Solutions.Sweep30E1

/-- The difference between the slope factor and the new height. -/
def gap (t : unitInterval) (y : ℝ) : ℝ := 1 - 2 * t.val - y

/-- The first of the two factors, applied to the slope in each chart. -/
def factor (t : unitInterval) (y : ℝ) : ℝ :=
  (Real.sqrt (gap t y ^ 2 + 4 * y) + gap t y) / 2

/-- The second factor, used as the new height. -/
def elevation (t : unitInterval) (y : ℝ) : ℝ :=
  (Real.sqrt (gap t y ^ 2 + 4 * y) - gap t y) / 2

/-- The slope and height factors preserve the horizontal coordinate. -/
theorem factor_mul (t : unitInterval) {y : ℝ} (h : 0 ≤ y) :
    factor t y * elevation t y = y := by
  unfold factor elevation
  nlinarith [Real.sq_sqrt (show 0 ≤ gap t y ^ 2 + 4 * y by positivity)]

/-- Heights stay nonnegative. -/
theorem elevation_nonneg (t : unitInterval) {y : ℝ} (h : 0 ≤ y) :
    0 ≤ elevation t y := by
  unfold elevation
  exact div_nonneg (sub_nonneg.mpr (Real.le_sqrt_of_sq_le (by linarith))) (by norm_num)

/-- An interior point stays in the interior. -/
theorem elevation_pos (t : unitInterval) {y : ℝ} (h : 0 < y) :
    0 < elevation t y := by
  refine lt_of_le_of_ne (elevation_nonneg t h.le) ?_
  intro he
  have hm := factor_mul t h.le
  rw [← he, mul_zero] at hm
  exact h.ne hm

/-- At time one even boundary points have positive height. -/
theorem elevation_end {y : ℝ} (h : 0 ≤ y) : 0 < elevation 1 y := by
  unfold elevation
  have hneg : gap 1 y < 0 := by
    change 1 - 2 * 1 - y < 0
    linarith
  exact div_pos (sub_pos.mpr (hneg.trans_le (Real.sqrt_nonneg _))) (by norm_num)

/-- Initially the slope factor is one and the elevation is the old height. -/
theorem initial {y : ℝ} (h : 0 ≤ y) : factor 0 y = 1 ∧ elevation 0 y = y := by
  have he : Real.sqrt (gap 0 y ^ 2 + 4 * y) = 1 + y := by
    rw [show gap 0 y ^ 2 + 4 * y = (1 + y) ^ 2 by
      simp only [gap, show (0 : unitInterval).val = 0 from rfl]
      ring, Real.sqrt_sq (by positivity)]
  unfold factor elevation
  rw [he]
  simp only [gap, show (0 : unitInterval).val = 0 from rfl]
  constructor <;> ring

variable {A : Set ℝ}

/-- Move the surface by changing height on the interior and compressing
directions along each boundary line. -/
def motion (t : unitInterval) (p : Space A) : Space A :=
  match p with
  | ⟨.upper x y hy, _⟩ => ⟨.upper x (elevation t y) (elevation_pos t hy), trivial⟩
  | ⟨.bdy a u, ha⟩ => patch ⟨a, ha⟩
      (u * factor t 0, ⟨elevation t 0, elevation_nonneg t le_rfl⟩)

/-- Formula on the interior in coordinates x/y and y. -/
theorem motion_sky (t : unitInterval) (p : Upper) :
    motion t (sky A p) = sky A
      (p.1 * factor t p.2, ⟨elevation t p.2, elevation_pos t p.2.property⟩) := by
  apply Subtype.ext
  have hy : 0 < p.2.val := p.2.property
  simp [motion, sky, mul_assoc, factor_mul t hy.le]

/-- The same formula holds in every boundary chart. -/
theorem motion_patch (t : unitInterval) (a : A) (p : Half) :
    motion t (patch a p) = patch a
      (p.1 * factor t p.2, ⟨elevation t p.2, elevation_nonneg t p.2.property⟩) := by
  by_cases hy : 0 < p.2.val
  · apply Subtype.ext
    simp [patch, PruferHalf.chart, hy, elevation_pos t hy, motion, mul_assoc, factor_mul t hy.le]
  have he : p = (p.1, (⟨0, le_rfl⟩ : Ici (0 : ℝ))) :=
    Prod.ext rfl (Subtype.ext (le_antisymm (not_lt.mp hy) p.2.property))
  rw [he, patch_zero]
  rfl

/-- The motion starts at the identity. -/
theorem motion_zero (p : Space A) : motion 0 p = p := by
  rcases cases_space p with ⟨x, rfl⟩ | ⟨a, u, rfl⟩
  · rw [motion_sky]
    have hy : 0 < x.2.val := x.2.property
    exact congrArg (sky A) (Prod.ext (by simp [(initial hy.le).1])
      (Subtype.ext (initial hy.le).2))
  rw [← patch_zero, motion_patch]
  exact congrArg (patch a) (Prod.ext (by simp [(initial le_rfl).1])
    (Subtype.ext (initial le_rfl).2))

/-- The motion ends in the upper half-plane. -/
theorem motion_one (p : Space A) : ∃ x : Upper, sky A x = motion 1 p := by
  rcases cases_space (motion 1 p) with ⟨x, hx⟩ | ⟨a, u, he⟩
  · exact ⟨x, hx.symm⟩
  rcases cases_space p with ⟨x, rfl⟩ | ⟨b, v, rfl⟩
  · rw [motion_sky] at he
    exact (edge_ne_sky a u _ he.symm).elim
  rw [← patch_zero, motion_patch] at he
  have hz : elevation 1 0 = 0 :=
    congrArg (fun p : Half ↦ p.2.val) (patch_eq_edge he).2
  exact ((elevation_end le_rfl).ne' hz).elim

end TopologyByExample.Pruefer
