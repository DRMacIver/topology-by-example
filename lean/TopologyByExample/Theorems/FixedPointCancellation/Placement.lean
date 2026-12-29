/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Interior
public import TopologyByExample.Theorems.FixedPointCancellation.Bend
public import TopologyByExample.Theorems.FixedPointCancellation.Pole
import Mathlib.Tactic.Linarith

/-!
# A working cube with an exposed pole

The two neighbours of a nonfixed pole may be moved outside a smaller
cube containing all the fixed points, by changing only the coordinates.
All points on the fixed axis retain their positions under the angular
bend.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

variable {X : Type} [MetricSpace X] {h : X ≃ₜ X} {e : E m → X} {H : E m ≃ₜ E m}

private theorem pole_inside [NeZero m] (a : Model (closedBall 0 1) h e H)
    (haxis : ∀ x ∈ closedBall 0 1, H x = x → x.1 = 0) :
    ∃ r ∈ Ioo (0 : ℝ) 1, ∃ e' H', Model (closedBall (0 : E m) r) h e' H' ∧
      r < ‖H' (0, r)‖ ∧ r < ‖H'.symm (0, r)‖ := by
  obtain ⟨r, ⟨hr, h₁⟩, hf⟩ := a.shrink
  let z : E m := (0, r)
  have hz : ‖z‖ = r := by
    rw [Prod.norm_def, norm_zero, Real.norm_eq_abs, abs_of_pos hr,
      max_eq_right hr.le]
  have hz' : z ∈ ball 0 1 := mem_ball_zero_iff.mpr (hz.trans_lt h₁)
  have hne : H z ≠ z := fun h' ↦
    (hf z (ball_subset_closedBall hz') h').ne hz
  have hd : Dense {x : E m | x.1 ≠ 0} :=
    (dense_compl_singleton (0 : V m)).preimage isOpenMap_fst
  obtain ⟨R, hR, hR', hx, hy⟩ := generic_neighbours H hne
    (closedBall_mem_nhds_of_mem hz') hd (isOpen_ne_fun continuous_fst continuous_const)
  obtain ⟨B, hB, hB', h₁', h₂'⟩ := angular_bend hr h₁ hx hy
  let W := R.trans B
  have hfix : B.symm z = z := B.symm_apply_eq.mpr (hB' z rfl).symm
  refine ⟨r, ⟨hr, h₁⟩, _, _, a.change W ?_ ?_, ?_, ?_⟩
  · exact fun _ hw ↦ hR.symm.maps (hB (closedBall_subset_closedBall h₁.le hw))
  · intro w hw hw'
    rw [Homeomorph.trans_apply, hR' w hw', hB' w (haxis w (interior_subset hw) hw')]
    exact ball_subset_interior_closedBall (mem_ball_zero_iff.mpr
      (hf w (interior_subset hw) hw'))
  · change r < ‖B (R (H (R.symm (B.symm z))))‖
    rwa [hfix]
  · change r < ‖B (R (H.symm (R.symm (B.symm z))))‖
    rwa [hfix]

/-- After a coordinate change the top pole has both adjacent orbit
points outside the unit cube. -/
theorem place_pole [NeZero m] (a : Model (closedBall 0 1) h e H)
    (haxis : ∀ x ∈ closedBall 0 1, H x = x → x.1 = 0) :
    ∃ e' H', Model (closedBall (0 : E m) 1) h e' H' ∧
      1 < ‖H' (0, 1)‖ ∧ 1 < ‖H'.symm (0, 1)‖ := by
  obtain ⟨r, ⟨hr, -⟩, e', H', b, hu, hv⟩ := pole_inside a haxis
  let R : E m ≃ₜ E m := Homeomorph.smulOfNeZero r hr.ne'
  have hn (x) : ‖R x‖ = r * ‖x‖ := by
    change ‖r • x‖ = _
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hr]
  have hns (x) : ‖x‖ = r * ‖R.symm x‖ := by
    rw [← hn, R.apply_symm_apply]
  have hz : R (0, 1) = (0, r) := by
    change (r • (0 : V m), r * 1) = _
    rw [smul_zero, mul_one]
  refine ⟨_, _, b.change R.symm ?_ ?_, ?_, ?_⟩
  · intro x hx
    rw [Homeomorph.symm_symm, mem_closedBall_zero_iff, hn]
    exact mul_le_of_le_one_right hr.le (mem_closedBall_zero_iff.mp hx)
  · intro x hx _
    rw [interior_closedBall _ hr.ne', mem_ball_zero_iff, hns x] at hx
    exact ball_subset_interior_closedBall (mem_ball_zero_iff.mpr
      (lt_of_mul_lt_mul_left (hx.trans_eq (mul_one _).symm) hr.le))
  · change 1 < ‖R.symm (H' (R (0, 1)))‖
    rw [hz]
    rw [hns] at hu
    exact lt_of_mul_lt_mul_left ((mul_one _).trans_lt hu) hr.le
  · change 1 < ‖R.symm (H'.symm (R (0, 1)))‖
    rw [hz]
    rw [hns] at hv
    exact lt_of_mul_lt_mul_left ((mul_one _).trans_lt hv) hr.le

end TopologyByExample.FixedPointIndex.Sweep
