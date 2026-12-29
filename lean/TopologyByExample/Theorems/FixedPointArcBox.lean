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
# Fitting a coordinate segment in a rectangular box

A segment in the direction of a coordinate axis admits arbitrarily
small neighbourhoods obtained by translating and rescaling the open
unit cube in each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

private def boxMap (a : V) {δ : ℝ} (h : ∀ j, 0 < a j + δ) : V ≃ₜ V where
  toFun x j := a j + (a j + δ) * x j
  invFun x j := (x j - a j) / (a j + δ)
  left_inv x := by
    ext j
    dsimp
    rw [add_sub_cancel_left, mul_div_cancel_left₀ _ (h j).ne']
  right_inv x := by
    ext j
    dsimp
    rw [mul_div_cancel₀ _ (h j).ne', add_sub_cancel]
  continuous_toFun := continuous_pi fun _ ↦ by fun_prop
  continuous_invFun := continuous_pi fun _ ↦ by fun_prop

/-- A chart box with its closure in the prescribed open neighbourhood
of a coordinate segment. -/
theorem coordinate_segment_box (k : Fin m) {v : V} (hv : ∀ j, 0 ≤ v j)
    (hz : ∀ j, j ≠ k → v j = 0) {U : Set V} (ho : IsOpen U)
    (hs : ∀ s : I, (s : ℝ) • v ∈ U) :
    ∃ D : V ≃ₜ V, (∀ s : I, (s : ℝ) • v ∈ D '' ball 0 1) ∧
      MapsTo D (closedBall 0 1) U := by
  let a (s : I) := (s : ℝ) • v
  have ha : Continuous a := continuous_subtypeVal.smul continuous_const
  obtain ⟨δ, hδ, hsub⟩ := (isCompact_range ha).exists_cthickening_subset_open ho
    (range_subset_iff.mpr hs)
  have hr (j) : 0 < v j / 2 + δ :=
    add_pos_of_nonneg_of_pos (div_nonneg (hv j) zero_le_two) hδ
  let D := boxMap (fun j ↦ v j / 2) hr
  refine ⟨D, fun s ↦ ⟨D.symm _, ?_, D.apply_symm_apply _⟩, ?_⟩
  · rw [mem_ball_zero_iff, pi_norm_lt_iff one_pos]
    intro j
    change ‖((s : ℝ) * v j - v j / 2) / (v j / 2 + δ)‖ < 1
    rw [Real.norm_eq_abs, abs_lt, lt_div_iff₀ (hr j), div_lt_iff₀ (hr j)]
    constructor
    · linarith only [hδ, mul_nonneg s.property.1 (hv j)]
    · linarith only [hδ, mul_le_of_le_one_left (hv j) s.property.2]
  · intro x hx
    have h : ‖x‖ ≤ 1 := mem_closedBall_zero_iff.mp hx
    have h' : |x k| ≤ 1 := (norm_le_pi_norm x k).trans h
    let t : I := ⟨(1 + x k) / 2, by
      obtain ⟨hl, hu⟩ := abs_le.mp h'
      constructor <;> linarith⟩
    have heq : D x - a t = δ • x := by
      ext j
      change v j / 2 + (v j / 2 + δ) * x j - (1 + x k) / 2 * v j = δ * x j
      by_cases he : j = k
      · subst j
        ring
      rw [hz _ he]
      ring
    refine hsub (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self t) ?_)
    rw [dist_eq_norm, heq, norm_smul, Real.norm_of_nonneg hδ.le]
    exact mul_le_of_le_one_right hδ.le h

end TopologyByExample.FixedPointIndex
