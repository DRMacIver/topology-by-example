/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import TopologyByExample.Theorems.BrownMonotoneEngulfing

/-!
# Expanding away from a fixed axis

A single radial bend on the angular factor moves any two off-axis
points outside an inner cube, fixing the axis and preserving the
outer cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open BrownMonotone

/-- Expand both horizontal radii beyond the threshold r. -/
theorem angular_bend {r : ℝ} (hr : 0 < r) (h₁ : r < 1) {x y : E m}
    (hx : x.1 ≠ 0) (hy : y.1 ≠ 0) :
    ∃ B : E m ≃ₜ E m, MapsTo B.symm (closedBall 0 1) (closedBall 0 1) ∧
      (∀ z, z.1 = 0 → B z = z) ∧ r < ‖B x‖ ∧ r < ‖B y‖ := by
  obtain ⟨b, hb, h⟩ := exists_between
    (lt_min hr (lt_min (norm_pos_iff.mpr hx) (norm_pos_iff.mpr hy)))
  obtain ⟨hbr, h'⟩ := lt_min_iff.mp h
  let R : V m ≃ₜ V m := radialBend 0 b r 1 le_rfl hb (hbr.trans h₁) hr h₁
  let B := R.prodCongr (Homeomorph.refl ℝ)
  have hB (z : E m) : B z = (R z.1, z.2) := rfl
  have h₀ : R 0 = 0 :=
    radialBend_eq_of_norm_le _ _ _ _ _ _ _ _ _ norm_zero.le
  have hmul (z : E m) (hz : b < ‖z.1‖) : r < ‖B z‖ := by
    rw [hB, Prod.norm_def]
    refine lt_of_lt_of_le (lt_of_not_ge ?_) (le_max_left _ _)
    exact fun h ↦ hz.not_ge
      ((norm_radialBend_le_iff _ _ _ _ le_rfl hb (hbr.trans h₁) hr h₁ _).mp h)
  refine ⟨B, ?_, fun z hz ↦ ?_, hmul x (lt_min_iff.mp h').1, hmul y (lt_min_iff.mp h').2⟩
  · intro z hz
    obtain ⟨w, rfl⟩ := B.surjective z
    rw [B.symm_apply_apply]
    rw [mem_closedBall_zero_iff, hB, Prod.norm_def, max_le_iff] at hz
    rw [mem_closedBall_zero_iff, Prod.norm_def, max_le_iff]
    refine ⟨?_, hz.2⟩
    rcases le_total ‖w.1‖ 1 with h | h
    · exact h
    have he : R w.1 = w.1 := radialBend_eq_of_le_norm _ _ _ _ _ _ _ _ _ h
    rw [he] at hz
    exact hz.1
  · rw [hB, hz, h₀, ← hz]

end TopologyByExample.FixedPointIndex.Sweep
