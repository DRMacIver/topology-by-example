/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Plane
public import Mathlib.Analysis.Convex.Basic
import Mathlib.Tactic.Linarith

/-!
# Open cube slices in the zero-sum hyperplane

Vary the nonintegral coordinates of a point, keeping each strictly
between its two neighbouring integers. The resulting set of variations
is an open bounded convex neighbourhood of zero in the tangent subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set Metric

variable {ι : Type*} [Fintype ι] (v : Plane ι)

/-- Allowed variations of the point inside the same open face of the cube. -/
def window : Set (tangent v) :=
  {w | ∀ i, Int.fract (v.val i) ≠ 0 →
    w.val.val i ∈ Ioo (-Int.fract (v.val i)) (1 - Int.fract (v.val i))}

theorem zero_mem_window : 0 ∈ window v := by
  intro i hi
  exact ⟨neg_lt_zero.mpr ((Int.fract_nonneg _).lt_of_ne' hi),
    sub_pos.mpr (Int.fract_lt_one _)⟩

private theorem coord_continuous (i : ι) :
    Continuous (fun w : tangent v ↦ w.val.val i) :=
  (continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal)

theorem window_open : IsOpen (window v) := by
  unfold window
  rw [ofPred_forall]
  apply isOpen_iInter_of_finite
  intro i
  rw [ofPred_forall]
  exact isOpen_iInter_of_finite fun _ ↦ isOpen_Ioo.preimage (coord_continuous v i)

theorem window_convex : Convex ℝ (window v) := by
  intro x hx y hy a b ha hb hab i hi
  exact convex_Ioo _ _ (hx i hi) (hy i hi) ha hb hab

theorem window_bounds {w : tangent v} (hw : w ∈ window v) (i : ι) :
    0 ≤ Int.fract (v.val i) + w.val.val i ∧ Int.fract (v.val i) + w.val.val i < 1 := by
  by_cases hi : Int.fract (v.val i) = 0
  · rw [tangent_zero v w i hi, hi, add_zero]
    exact ⟨le_rfl, zero_lt_one⟩
  obtain ⟨h₁, h₂⟩ := hw i hi
  constructor <;> linarith

theorem window_closure_bounds {w : tangent v} (hw : w ∈ closure (window v)) (i : ι) :
    Int.fract (v.val i) + w.val.val i ∈ Icc (0 : ℝ) 1 := by
  have hc : Continuous (fun u : tangent v ↦ Int.fract (v.val i) + u.val.val i) :=
    continuous_const.add (coord_continuous v i)
  refine closure_minimal ?_ ((isClosed_Icc (a := (0 : ℝ)) (b := 1)).preimage hc) hw
  exact fun _ hu ↦ ⟨(window_bounds v hu i).1, (window_bounds v hu i).2.le⟩

theorem window_bounded : Bornology.IsBounded (window v) := by
  have hb : Bornology.IsBounded (closedBall (0 : tangent v) 1) := isBounded_closedBall
  refine hb.subset fun w hw ↦ ?_
  rw [mem_closedBall_zero_iff]
  change ‖w.val.val‖ ≤ 1
  refine (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i ↦ ?_
  rw [Real.norm_eq_abs, abs_le]
  obtain ⟨hl, hu⟩ := window_bounds v hw i
  constructor <;> linarith [Int.fract_nonneg (v.val i), Int.fract_lt_one (v.val i)]

end TopologyByExample.TwistedTorus
