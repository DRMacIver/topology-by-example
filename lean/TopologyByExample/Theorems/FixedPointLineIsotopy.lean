/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Tactic.Linarith

/-!
# Small translations in a prescribed direction

Cut a translation off by the distance to the boundary of a ball. The added term
is a contraction, so every positive time moves exactly the open ball.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex

open scoped unitInterval NNReal

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A translation with a conical cutoff has a unique inverse image for every point. -/
theorem tent_bijective [CompleteSpace E] (c v : E) (r : ℝ) (hv : ‖v‖ ≤ 1 / 2) :
    Function.Bijective (fun x ↦ x + max 0 (r - dist x c) • v) := by
  let f (w x : E) := w - max 0 (r - dist x c) • v
  have hf (w : E) : ContractingWith (1 / 2 : ℝ≥0) (f w) := by
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun x y ↦ ?_⟩
    have h : |max 0 (r - dist y c) - max 0 (r - dist x c)| ≤ dist x y := by
      rw [max_comm 0, max_comm 0]
      refine (abs_max_sub_max_le_abs _ _ _).trans ?_
      rw [sub_sub_sub_cancel_left]
      exact abs_dist_sub_le x y c
    dsimp only [f]
    rw [dist_eq_norm, sub_sub_sub_cancel_left, ← sub_smul, norm_smul, Real.norm_eq_abs]
    push_cast
    rw [mul_comm (1 / 2 : ℝ)]
    exact mul_le_mul h hv (norm_nonneg v) dist_nonneg
  constructor
  · intro x y hxy
    let w := y + max 0 (r - dist y c) • v
    exact (hf w).fixedPoint_unique' (x := x) (y := y)
      (sub_eq_iff_eq_add.mpr hxy.symm) (sub_eq_iff_eq_add.mpr rfl)
  · intro w
    exact ⟨ContractingWith.fixedPoint (f w) (hf w),
      (sub_eq_iff_eq_add.mp (hf w).fixedPoint_isFixedPt).symm⟩

/-- Move exactly the interior of a ball along positive multiples of a nonzero vector. -/
theorem line_isotopy [ProperSpace E] (c v : E) (hv : v ≠ 0) {r : ℝ} (hr : 0 < r) :
    ∃ F : Isotopy E, (∀ t z, z ∉ ball c r → F.map t z = z) ∧
      ∀ t : I, t ≠ 0 → ∀ z ∈ ball c r, ∃ a : ℝ, 0 < a ∧ F.map t z - z = a • v := by
  let a := (1 / 2 : ℝ) / ‖v‖
  have hv' : 0 < ‖v‖ := norm_pos_iff.mpr hv
  have ha : 0 < a := by unfold a; positivity
  let w (t : I) := ((t : ℝ) * a) • v
  have hw (t : I) : ‖w t‖ ≤ 1 / 2 := by
    dsimp only [w]
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (mul_nonneg t.property.1 ha.le),
      mul_assoc, show a * ‖v‖ = 1 / 2 by exact div_mul_cancel₀ _ hv'.ne']
    exact mul_le_of_le_one_left (by norm_num) t.property.2
  let f (t : I) (z : E) := z + max 0 (r - dist z c) • w t
  have hc : Continuous fun p : I × E ↦ f p.1 p.2 := by
    unfold f w
    fun_prop
  have h₀ (z : E) : f 0 z = z := by simp [f, w]
  have hb (t : I) (z : E) : dist (f t z) z ≤ r * (1 / 2) := by
    dsimp only [f]
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (le_max_left _ _)]
    exact mul_le_mul (max_le hr.le (sub_le_self _ dist_nonneg)) (hw t) (norm_nonneg _) hr.le
  obtain ⟨F, hF⟩ := Isotopy.exists_of_bounded f hc h₀ (fun t ↦ tent_bijective c _ r (hw t)) hb
  refine ⟨F, fun t z hz ↦ ?_, fun t ht z hz ↦ ?_⟩
  · have h : r ≤ dist z c := le_of_not_gt hz
    rw [hF]
    simp [f, max_eq_left (sub_nonpos.mpr h)]
  · have ht' : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1
      (Ne.symm (unitInterval.coe_ne_zero.mpr ht))
    have hr' := sub_pos.mpr (mem_ball.mp hz)
    refine ⟨(r - dist z c) * ((t : ℝ) * a), mul_pos hr' (mul_pos ht' ha), ?_⟩
    rw [hF]
    dsimp only [f, w]
    rw [max_eq_right hr'.le, add_sub_cancel_left, smul_smul]

end TopologyByExample.FixedPointIndex
