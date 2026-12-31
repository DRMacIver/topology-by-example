/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Isolated

/-!
# A ball contained in a linear germ

Translation and a common positive scaling of the coordinates turn
the germ into a formula on the closed unit ball without changing its
linear part.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {f : X → X} {e : E → X} {x : E} {A : E →ₗ[ℝ] E}

/-- Zoom in on an affine formula. -/
theorem Germ.window (h : Germ f e x A) :
    ∃ c : E ≃ₜ E, c 0 = x ∧
      (∀ (B : E →ₗ[ℝ] E) y, c (B y) = x + B (c y - x)) ∧
      ∀ y, ‖y‖ ≤ 1 → f (e (c y)) = e (c (A y)) := by
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp h.centred
  let c : E ≃ₜ E :=
    (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addLeft x)
  have he (y) : c y = x + r • y := rfl
  refine ⟨c, by rw [he, smul_zero, add_zero], fun B y ↦ ?_, fun y hy ↦ ?_⟩
  · rw [he, he, add_sub_cancel_left, map_smul]
  have hy' : r • y ∈ closedBall 0 r := by
    rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_pos hr]
    exact mul_le_of_le_one_right hr.le hy
  rw [he, he, ← map_smul]
  exact hs hy'

theorem germ_of_window {c : E ≃ₜ E} (hc : c 0 = x)
    (ha : ∀ y, c (A y) = x + A (c y - x))
    (h : ∀ᶠ y in 𝓝 0, f (e (c y)) = e (c (A y))) : Germ f e x A := by
  have ht : Tendsto c.symm (𝓝 x) (𝓝 0) := by
    simpa only [← hc, c.symm_apply_apply] using c.symm.continuous.tendsto x
  filter_upwards [ht.eventually h] with z hz
  rwa [ha, c.apply_symm_apply] at hz

end TopologyByExample.FixedPointIndex.Cancellation
