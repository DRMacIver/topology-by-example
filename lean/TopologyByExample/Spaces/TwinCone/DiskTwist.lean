/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.DiskMotion
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# Local rotations of the split disk

Rotate about a point by an angle depending smoothly on the squared
distance to that point. The distance is unchanged, so reversing the
angle gives the inverse motion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Complex Metric

namespace TopologyByExample.TwinCone.Motion

private noncomputable def twistMap (c : ℂ) (b : ℝ → ℝ) (t : ℝ) (z : ℂ) :=
  c + exp (↑(t * b (‖z - c‖ ^ 2)) * I) * (z - c)

private theorem turn_diff (c : ℂ) {b : ℝ → ℝ} (hb : Differentiable ℝ b) (t : ℝ) :
    Differentiable ℝ (twistMap c b t) := by
  have hd : Differentiable ℝ (fun z : ℂ ↦ ‖z - c‖ ^ 2) :=
    (differentiable_id.sub (differentiable_const c)).norm_sq ℝ
  unfold twistMap
  fun_prop

private theorem turn_radius (c : ℂ) (b : ℝ → ℝ) (t : ℝ) (z : ℂ) :
    ‖twistMap c b t z - c‖ = ‖z - c‖ := by
  rw [twistMap, add_sub_cancel_left, norm_mul, norm_exp_ofReal_mul_I, one_mul]

private theorem turn_inverse (c : ℂ) (b : ℝ → ℝ) (t : ℝ) (z : ℂ) :
    twistMap c b (-t) (twistMap c b t z) = z := by
  rw [twistMap, turn_radius, twistMap, add_sub_cancel_left, neg_mul, ofReal_neg, neg_mul,
    ← mul_assoc, ← exp_add, neg_add_cancel, exp_zero, one_mul, add_sub_cancel]

/-- A rotation about a point agrees with a motion on the inner disk whenever
the larger concentric disk lies in the split locus. -/
public theorem twist (c : ℂ) (r R : ℝ) (hr : 0 < r) (hR : r < R)
    (hb : ball c R ⊆ centres) (u : ℂ) (hu : ‖u‖ = 1) :
    ∃ m : Motion, ∀ z ∈ ball c r, m.f z = c + u * (z - c) := by
  have hR' := hr.trans hR
  have hd : 0 < R ^ 2 - r ^ 2 := sub_pos.mpr ((sq_lt_sq₀ hr.le hR'.le).mpr hR)
  let b (d : ℝ) := Real.smoothTransition ((R ^ 2 - d) / (R ^ 2 - r ^ 2))
  have hdiff : Differentiable ℝ b := by
    have hs : Differentiable ℝ Real.smoothTransition :=
      (Real.smoothTransition.contDiff (n := 1)).differentiable one_ne_zero
    exact hs.comp ((differentiable_const _ |>.sub differentiable_id).div_const _)
  have hfix (z : ℂ) (hz : z ∉ ball c R) : twistMap c b u.arg z = z := by
    rw [mem_ball_iff_norm, not_lt] at hz
    have hzero : b (‖z - c‖ ^ 2) = 0 :=
      Real.smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
        (sub_nonpos.mpr ((sq_le_sq₀ hR'.le (norm_nonneg _)).mpr hz)) hd.le)
    simp [twistMap, hzero]
  have keep {S : Set ℂ} (h : ball c R ⊆ S) (z : ℂ) : twistMap c b u.arg z ∈ S ↔ z ∈ S := by
    by_cases hz : z ∈ ball c R
    · exact iff_of_true (h (by rwa [mem_ball_iff_norm, turn_radius, ← mem_ball_iff_norm])) (h hz)
    · rw [hfix z hz]
  let e : ℂ ≃ₜ ℂ := {
    toFun := twistMap c b u.arg
    invFun := twistMap c b (-u.arg)
    left_inv := turn_inverse c b u.arg
    right_inv := by
      intro z
      simpa only [neg_neg] using turn_inverse c b (-u.arg) z
    continuous_toFun := (turn_diff c hdiff _).continuous
    continuous_invFun := (turn_diff c hdiff _).continuous }
  refine ⟨⟨e, turn_diff c hdiff _, turn_diff c hdiff _, hfix 0 (fun h ↦ (hb h).2 rfl),
    keep (hb.trans (centres_sub.trans ball_subset_closedBall)), keep hb⟩, fun z hz ↦ ?_⟩
  have hone : b (‖z - c‖ ^ 2) = 1 := by
    apply Real.smoothTransition.one_of_one_le
    rw [one_le_div hd]
    exact sub_le_sub_left ((sq_le_sq₀ (norm_nonneg _) hr.le).mpr (mem_ball_iff_norm.mp hz).le) _
  have hexp : exp (u.arg * I) = u := by
    simpa only [hu, ofReal_one, one_mul] using norm_mul_exp_arg_mul_I u
  change twistMap c b u.arg z = _
  rw [twistMap, hone, mul_one, hexp]

end TopologyByExample.TwinCone.Motion
