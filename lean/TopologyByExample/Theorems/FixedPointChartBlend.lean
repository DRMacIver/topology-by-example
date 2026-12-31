/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartTarget
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Making continuous coordinate targets stationary off a small cube

Extend a bounded map from a compact embedded set, then interpolate with
the identity in a collar. On the original compactum the interpolated
value is no farther from the given target than the starting point was.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P : Type} [TopologicalSpace P]
local notation "V" => (Fin m → ℝ)

/-- Extend a continuous map from a closed embedded set with values in
a prescribed closed cube, keeping the same bound. -/
theorem extend_to_cube {z : P → V} (hz : IsClosedEmbedding z)
    {g : P → V} (hg : Continuous g) {r : ℝ} (hr : 0 ≤ r) (h : ∀ x, ‖g x‖ ≤ r) :
    ∃ v : V → V, Continuous v ∧ (∀ y, ‖v y‖ ≤ r) ∧ ∀ x, v (z x) = g x := by
  choose a ha hb he using fun j ↦ extend_clamped hz (continuous_pi_iff.mp hg j) hr
  refine ⟨fun y j ↦ a j y, continuous_pi ha, fun y ↦ ?_, fun x ↦ funext fun j ↦ ?_⟩
  · rw [pi_norm_le_iff_of_nonneg hr]
    exact fun i ↦ by rw [Real.norm_eq_abs]; exact hb _ _
  · exact he j x (by rw [← Real.norm_eq_abs]; exact (norm_le_pi_norm _ _).trans (h x))

private theorem blend_bound {x y : V} {r t : ℝ}
    (hx : ‖x‖ ≤ r) (hy : ‖y‖ ≤ r) (ht : t ∈ Icc (0 : ℝ) 1) :
    ‖t • x + (1 - t) • y‖ ≤ r := by
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_nonneg ht.1, abs_of_nonneg (sub_nonneg.mpr ht.2)]
  exact (add_le_add (mul_le_mul_of_nonneg_left hx ht.1)
    (mul_le_mul_of_nonneg_left hy (sub_nonneg.mpr ht.2))).trans_eq (by ring)

/-- Extend the data in a central cube as a chart target, retaining
the prescribed values in the inner cube and moving towards them in
the collar. -/
theorem blend_chart_target {z : P → V} (hz : IsClosedEmbedding z)
    {g : P → V} (hg : Continuous g) (h : ∀ x, ‖g x‖ ≤ 1 / 8) :
    ∃ f : V → V, ChartTarget f ∧ (∀ y, 1 / 16 ≤ ‖y‖ → f y = y) ∧
      (∀ x, ‖z x‖ ≤ 1 / 32 → f (z x) = g x) ∧
      ∀ x, dist (f (z x)) (g x) ≤ dist (z x) (g x) := by
  obtain ⟨v, hv, hb, he⟩ := extend_to_cube hz hg (by norm_num) h
  have hsub : closedBall (0 : V) (1 / 32) ⊆ ball 0 (1 / 16) :=
    closedBall_subset_ball (by norm_num)
  obtain ⟨β, h₀, h₁, hr⟩ := exists_continuous_zero_one_of_isClosed
    isOpen_ball.isClosed_compl isClosed_closedBall
    (disjoint_left.mpr fun _ h h' ↦ h (hsub h'))
  let f (y : V) := β y • v y + (1 - β y) • y
  have hfix (y : V) (hy : 1 / 16 ≤ ‖y‖) : f y = y := by
    have ht : β y = 0 := h₀ (fun h ↦ hy.not_gt (mem_ball_zero_iff.mp h))
    simp [f, ht]
  refine ⟨f, ⟨by unfold f; fun_prop, fun y hy ↦ ?_⟩, hfix, fun x hx ↦ ?_, fun x ↦ ?_⟩
  · have hy' : ‖y‖ ≤ 1 / 8 :=
      le_trans (le_of_not_ge fun h ↦ hy (hfix y h)) (by norm_num)
    exact ⟨hy', blend_bound (hb _) hy' (hr _)⟩
  · have ht : β (z x) = 1 := h₁ (mem_closedBall_zero_iff.mpr hx)
    simp [f, ht, he]
  · have ht := hr (z x)
    have heq : f (z x) - g x = (1 - β (z x)) • (z x - g x) := by
      unfold f
      rw [he, smul_sub, sub_smul, sub_smul, one_smul, one_smul]
      abel
    rw [dist_eq_norm, dist_eq_norm, heq, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (sub_nonneg.mpr ht.2)]
    exact mul_le_of_le_one_left (norm_nonneg _) (sub_le_self _ ht.1)

end TopologyByExample.FixedPointIndex
