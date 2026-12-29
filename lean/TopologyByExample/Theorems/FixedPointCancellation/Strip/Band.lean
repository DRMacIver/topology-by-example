/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripCoordinates
import Mathlib.Tactic.Linarith

/-!
# The taper region around the middle of the axis

Measure horizontal room by the distance from the nearer end of a
smaller interval. The room available for motion also depends on the
transverse distance from the axis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

variable {r R s : ℝ}

/-- Signed horizontal room at s. -/
def width (r s : ℝ) : ℝ := min (s - r) (1 - r - s)

theorem width_pos : 0 < width r s ↔ s ∈ Ioo r (1 - r) := by
  simp only [width, lt_min_iff, sub_pos, mem_Ioo]

theorem width_zero (h : s ∉ Icc r (1 - r)) : width r s ≤ 0 :=
  le_of_not_gt fun hp ↦ h (Ioo_subset_Icc_self (width_pos.mp hp))

theorem width_lipschitz (r s t : ℝ) : |width r s - width r t| ≤ |s - t| := by
  refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
  rw [sub_sub_sub_cancel_right, sub_sub_sub_cancel_left, abs_sub_comm t s, max_self]

/-- The compact cylinder containing both changes of coordinates. -/
def band (n : ℕ) (r R : ℝ) : Set (Space n) := Icc r (1 - r) ×ˢ closedBall 0 R

theorem compact_band (n : ℕ) (r R : ℝ) : IsCompact (band n r R) :=
  isCompact_Icc.prod (isCompact_closedBall _ _)

theorem band_mem {p : Space n} : p ∈ band n r R ↔ p.1 ∈ Icc r (1 - r) ∧ ‖p.2‖ ≤ R :=
  and_congr_right fun _ ↦ mem_closedBall_zero_iff

/-- Cutoff for either coordinate change at transverse distance t. -/
def roomAt (r R s t : ℝ) : ℝ := min (width r s) (R - t)

theorem roomAt_pos (hR : 0 < R) (hs : s ∈ Ioo r (1 - r)) :
    0 < roomAt r R s 0 := lt_min (width_pos.mpr hs) (by simpa using hR)

theorem roomAt_lipschitz (r R s u t : ℝ) :
    |roomAt r R s t - roomAt r R u t| ≤ |s - u| := by
  apply (abs_min_sub_min_le_max _ _ _ _).trans
  rw [sub_self, abs_zero]
  exact max_le (width_lipschitz _ _ _) (abs_nonneg _)

theorem roomAt_off {p : Space n} (hp : p ∉ band n r R) :
    roomAt r R p.1 ‖p.2‖ ≤ 0 := by
  by_cases hs : p.1 ∈ Icc r (1 - r)
  · exact (min_le_right _ _).trans (sub_nonpos.mpr (le_of_not_ge fun h ↦
      hp (band_mem.mpr ⟨hs, h⟩)))
  exact (min_le_left _ _).trans (width_zero hs)

theorem roomAt_expand_off {p : Space n} (hp : p ∉ band n r R) :
    roomAt r R p.1 |p.2.1| ≤ ‖p.2.2‖ := by
  by_cases hs : p.1 ∈ Icc r (1 - r)
  · have he : R < ‖p.2‖ := lt_of_not_ge fun h ↦ hp (band_mem.mpr ⟨hs, h⟩)
    rw [Prod.norm_def, Real.norm_eq_abs] at he
    apply (min_le_right _ _).trans
    rcases lt_max_iff.mp he with h | h <;> linarith [norm_nonneg p.2.2, abs_nonneg p.2.1]
  exact (min_le_left _ _).trans ((width_zero hs).trans (norm_nonneg _))

end TopologyByExample.FixedPointIndex.Cancellation
