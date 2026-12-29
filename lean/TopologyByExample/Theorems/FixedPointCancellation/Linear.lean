/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Move
public import TopologyByExample.Theorems.FixedPointCancellation.Perturb
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# Installing a linear change near a point

Multiply the difference from the identity by a piecewise linear cut-off.
Its Lipschitz constant grows by at most a factor of three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [NormedAddCommGroup E]

private def taper (x : E) : ℝ := min 1 (max (2 - 2 * ‖x‖) 0)

private theorem taper_lip (x y : E) : |taper x - taper y| ≤ 2 * ‖x - y‖ := by
  refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ ?_)
  · rw [sub_self, abs_zero]
    positivity
  refine (abs_max_sub_max_le_abs _ _ _).trans ?_
  rw [sub_sub_sub_cancel_left, ← mul_sub, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2),
    abs_sub_comm]
  exact mul_le_mul_of_nonneg_left (abs_norm_sub_norm_le x y) (by norm_num)

private theorem taper_zero {x : E} (hx : 1 ≤ ‖x‖) : taper x = 0 := by
  unfold taper
  rw [max_eq_right (by linarith), min_eq_right zero_le_one]

private theorem taper_one {x : E} (hx : ‖x‖ ≤ 1 / 2) : taper x = 1 :=
  min_eq_left (le_max_of_le_left (by linarith))

variable [NormedSpace ℝ E]

private theorem taper_bound (L : E →ₗ[ℝ] E) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ x, ‖L x‖ ≤ c * ‖x‖) (x y : E) (hy : ‖y‖ ≤ 1) :
    ‖taper x • L x - taper y • L y‖ ≤ 3 * c * ‖x - y‖ := by
  rw [show taper x • L x - taper y • L y =
    taper x • L (x - y) + (taper x - taper y) • L y by
      rw [map_sub, smul_sub, sub_smul]
      abel]
  refine (norm_add_le _ _).trans ?_
  have hx : ‖taper x‖ ≤ 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (le_min zero_le_one (le_max_right _ _))]
    exact min_le_left _ _
  rw [norm_smul, norm_smul, Real.norm_eq_abs (taper x - taper y)]
  have h' := (mul_le_of_le_one_left (norm_nonneg _) hx).trans (h (x - y))
  have h'' := mul_le_mul (taper_lip x y)
    ((h y).trans (mul_le_of_le_one_right hc hy)) (norm_nonneg _) (by positivity)
  linarith only [h', h'']

variable [ProperSpace E]

/-- A linear perturbation with the transition following straight segments. -/
theorem linear_perturb_segment (L : E →ₗ[ℝ] E) {c : ℝ} (hc : 0 ≤ c) (hc' : 3 * c < 1)
    (h : ∀ x, ‖L x‖ ≤ c * ‖x‖) :
    ∃ g : E ≃ₜ E, (∀ x, 1 ≤ ‖x‖ → g x = x) ∧
      (∀ x, ‖x‖ ≤ 1 / 2 → g x = x + L x) ∧
      ∀ x, ∃ t ∈ Icc (0 : ℝ) 1, g x = x + t • L x := by
  obtain ⟨g, hg⟩ := perturb (fun x ↦ taper x • L x) (by positivity) hc' (fun x y ↦ by
    rcases le_total ‖y‖ 1 with hy | hy
    · exact taper_bound L hc h x y hy
    rcases le_total ‖x‖ 1 with hx | hx
    · rw [norm_sub_rev, norm_sub_rev x y]
      exact taper_bound L hc h y x hx
    rw [taper_zero hx, taper_zero hy, zero_smul, zero_smul, sub_zero, norm_zero]
    positivity)
  refine ⟨g, fun x hx ↦ ?_, fun x hx ↦ ?_, fun x ↦
    ⟨taper x, ⟨le_min zero_le_one (le_max_right _ _), min_le_left _ _⟩, hg x⟩⟩
  · rw [hg, taper_zero hx, zero_smul, add_zero]
  rw [hg, taper_one hx, one_smul]

/-- A linear perturbation, realized exactly on the half ball. -/
theorem linear_perturb (L : E →ₗ[ℝ] E) {c : ℝ} (hc : 0 ≤ c) (hc' : 3 * c < 1)
    (h : ∀ x, ‖L x‖ ≤ c * ‖x‖) :
    ∃ g : E ≃ₜ E, (∀ x, 1 ≤ ‖x‖ → g x = x) ∧
      ∀ x, ‖x‖ ≤ 1 / 2 → g x = x + L x := by
  obtain ⟨g, hg, h₁, _⟩ := linear_perturb_segment L hc hc' h
  exact ⟨g, hg, h₁⟩

/-- A compactly supported homeomorphism agreeing with a translation near a point. -/
theorem local_translation (a b : E) :
    ∃ g : E ≃ₜ E, Inside g univ ∧ ∀ᶠ x in 𝓝 a, g x = x - a + b := by
  obtain ⟨r, hr⟩ := exists_gt ‖b - a‖
  have hr' := (norm_nonneg _).trans_lt hr
  obtain ⟨g, hg, hg'⟩ := translate (a := a) hr' hr
  refine ⟨g, ⟨closedBall a (2 * r), subset_univ _, isCompact_closedBall _ _,
    fun x hx ↦ hg x (le_of_not_ge (mt mem_closedBall.mpr hx))⟩, ?_⟩
  filter_upwards [ball_mem_nhds a hr'] with x hx
  rw [hg' x (mem_ball.mp hx).le]
  abel

end TopologyByExample.FixedPointIndex.Cancellation
