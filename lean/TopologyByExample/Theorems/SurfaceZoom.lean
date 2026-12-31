/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceRegular
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Tactic.Linarith

/-!
# Choosing a small disc in a chart

Rescale near one marked point so that the closed unit disc fits into
the given region and the other point lies outside twice the disc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Surface

theorem zoom {p q : ℂ} (hne : p ≠ q) {U : Set ℂ} (hu : U ∈ 𝓝 p) :
    ∃ M : ℂ ≃ₜ ℂ, M 0 = p ∧ MapsTo M (closedBall 0 1) U ∧
      2 < ‖M.symm q‖ ∧ Regular M.symm q := by
  obtain ⟨s, hs, hsu⟩ := nhds_basis_closedBall.mem_iff.mp hu
  have hd := dist_pos.mpr hne.symm
  let r := min s (dist q p / 3)
  have hr : 0 < r := lt_min hs (by linarith)
  let M : ℂ ≃ₜ ℂ := (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight p)
  have he (x : ℂ) : M x = r • x + p := rfl
  have hi (x : ℂ) : M.symm x = r⁻¹ • (x - p) := by
    change r⁻¹ • (x + -p) = _
    rw [sub_eq_add_neg]
  refine ⟨M, by rw [he, smul_zero, zero_add], fun z hz ↦ hsu ?_, ?_, ?_⟩
  · rw [mem_closedBall, he, dist_eq_norm, add_sub_cancel_right, norm_smul,
      Real.norm_of_nonneg hr.le]
    exact (mul_le_of_le_one_right hr.le (mem_closedBall_zero_iff.mp hz)).trans (min_le_left _ _)
  · rw [hi, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le), ← dist_eq_norm,
      lt_inv_mul_iff₀ hr]
    have h : r ≤ dist q p / 3 := min_le_right _ _
    linarith
  · have h₁ : ContDiffAt ℝ 2 M.symm q := by
      simp_rw [funext hi]
      fun_prop
    have h₂ : ContDiffAt ℝ 2 M (M.symm q) := by
      rw [funext he]
      fun_prop
    exact Regular.of_leftInverse h₁ h₂ (Eventually.of_forall M.apply_symm_apply)

end TopologyByExample.FixedPointIndex.Surface
