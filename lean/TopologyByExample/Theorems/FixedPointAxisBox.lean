/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A rectangular neighbourhood preserving the coordinate axis

Thicken a segment by a small cube and write the resulting box as
the image of the closed unit cube under a diagonal affine map.
The segment stays on its coordinate axis in these new coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

/-- Place the segment in a small box with coordinates keeping it
on the axis k. -/
theorem coordinate_axis_box (k : Fin m) {v : V} (hv : ∀ j, 0 ≤ v j)
    (hz : ∀ j, j ≠ k → v j = 0) {U : Set V} (ho : IsOpen U)
    (hs : ∀ s : I, (s : ℝ) • v ∈ U) :
    ∃ D : V ≃ₜ V, (∀ s : I, ∃ z ∈ ball 0 1, D z = (s : ℝ) • v ∧
      ∀ j, j ≠ k → z j = 0) ∧ MapsTo D (closedBall 0 1) U := by
  let a (s : I) := (s : ℝ) • v
  have ha : Continuous a := continuous_subtypeVal.smul continuous_const
  obtain ⟨δ, hδ, hsub⟩ := (isCompact_range ha).exists_cthickening_subset_open ho
    (range_subset_iff.mpr hs)
  have hr (j) : 0 < v j / 2 + δ :=
    add_pos_of_nonneg_of_pos (div_nonneg (hv j) zero_le_two) hδ
  let d (j) : ℝ ≃ₜ ℝ := (Homeomorph.smulOfNeZero (v j / 2 + δ) (hr j).ne').trans
    (Homeomorph.addRight (v j / 2))
  let D : V ≃ₜ V := Homeomorph.piCongrRight d
  refine ⟨D, fun s ↦ ?_, fun x hx ↦ ?_⟩
  · let z (j) := ((s : ℝ) * v j - v j / 2) / (v j / 2 + δ)
    refine ⟨z, ?_, ?_, fun j hj ↦ by simp [z, hz j hj]⟩
    · rw [mem_ball_zero_iff, pi_norm_lt_iff one_pos]
      intro j
      rw [Real.norm_eq_abs, abs_lt]
      unfold z
      rw [lt_div_iff₀ (hr j), div_lt_iff₀ (hr j)]
      constructor
      · linarith only [hδ, mul_nonneg s.property.1 (hv j)]
      · linarith only [hδ, mul_le_of_le_one_left (hv j) s.property.2]
    ext j
    change (v j / 2 + δ) * z j + v j / 2 = (s : ℝ) * v j
    unfold z
    rw [mul_div_cancel₀ _ (hr j).ne', sub_add_cancel]
  have h : ‖x‖ ≤ 1 := mem_closedBall_zero_iff.mp hx
  have h' : |x k| ≤ 1 := (norm_le_pi_norm x k).trans h
  let t : I := ⟨(1 + x k) / 2, by
    obtain ⟨hl, hu⟩ := abs_le.mp h'
    constructor <;> linarith⟩
  have heq : D x - a t = δ • x := by
    ext j
    change (v j / 2 + δ) * x j + v j / 2 - (1 + x k) / 2 * v j = δ * x j
    by_cases he : j = k
    · subst j
      ring
    rw [hz _ he]
    ring
  refine hsub (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self t) ?_)
  rw [dist_eq_norm, heq, norm_smul, Real.norm_of_nonneg hδ.le]
  exact mul_le_of_le_one_right hδ.le h

end TopologyByExample.FixedPointIndex
