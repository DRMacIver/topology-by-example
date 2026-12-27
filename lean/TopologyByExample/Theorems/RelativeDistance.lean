/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith

/-!
# Iteration of relative distance estimates

A one-step estimate at a fixed ratio in a normed space can
be iterated along segments. Applying the estimate to the inverse
controls ratios greater than one for the original map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [MetricSpace Y]
  {f : X → Y} {δ : ℝ}

/-- Repeat a factor-two relative distance improvement along a segment. -/
theorem dist_le_of_dist_le_pow_mul (hδ : 0 < δ)
    (h : ∀ a b z, dist z a ≤ δ * dist b a → dist (f z) (f a) ≤ dist (f b) (f a) / 2)
    (n : ℕ) (a b z : X) (hz : dist z a ≤ δ ^ (n + 1) * dist b a) :
    dist (f z) (f a) ≤ dist (f b) (f a) / 2 ^ (n + 1) := by
  induction n generalizing b with
  | zero =>
    simpa using h a b z (by simpa using hz)
  | succ n ih =>
    let w := δ • (b - a) + a
    have hw : dist w a = δ * dist b a := by
      simp [w, dist_eq_norm, norm_smul, Real.norm_of_nonneg hδ.le]
    refine (ih w ?_).trans ?_
    · rw [hw, ← mul_assoc, ← pow_succ]
      exact hz
    · rw [pow_succ _ (n + 1), mul_comm, div_mul_eq_div_div]
      exact div_le_div_of_nonneg_right (h a b w hw.le) (by positivity)

/-- One relative distance improvement implies improvements by
every prescribed factor, uniformly in the base point. -/
theorem exists_dist_scale_of_halving (hδ : 0 < δ)
    (h : ∀ a b z, dist z a ≤ δ * dist b a → dist (f z) (f a) ≤ dist (f b) (f a) / 2)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ r > 0, ∀ a b z, dist z a ≤ r * dist b a → dist (f z) (f a) ≤ ε * dist (f b) (f a) := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (2 : ℝ)⁻¹ < 1 by norm_num)
  refine ⟨δ ^ (n + 1), by positivity, ?_⟩
  intro a b z hz
  have hr : ((2 : ℝ) ^ (n + 1))⁻¹ ≤ ε := by
    rw [← inv_pow, pow_succ]
    exact (mul_le_of_le_one_right (by positivity) (by norm_num)).trans hn.le
  rw [mul_comm]
  exact (dist_le_of_dist_le_pow_mul hδ h n a b z hz).trans
    (by rw [div_eq_mul_inv]; exact mul_le_mul_of_nonneg_left hr dist_nonneg)

/-- A halving estimate for the inverse controls all ratios for a
bijection. -/
theorem exists_dist_ratio_of_inverse_halving {e : Y ≃ X} (hδ : 0 < δ)
    (h : ∀ a b z, dist z a ≤ δ * dist b a →
      dist (e.symm z) (e.symm a) ≤ dist (e.symm b) (e.symm a) / 2)
    {C : ℝ} (hc : 1 ≤ C) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ x y z, dist z x ≤ C * dist y x →
      dist (e z) (e x) ≤ D * dist (e y) (e x) := by
  have hc' := zero_lt_one.trans_le hc
  obtain ⟨r, hr, h⟩ := exists_dist_scale_of_halving hδ h (ε := (2 * C)⁻¹) (by positivity)
  refine ⟨max 1 r⁻¹, le_max_left .., ?_⟩
  intro x y z hz
  by_contra! hl
  have hle : dist (e y) (e x) < r * dist (e z) (e x) :=
    (inv_mul_lt_iff₀ hr).mp
      ((mul_le_mul_of_nonneg_right (le_max_right _ _) dist_nonneg).trans_lt hl)
  have hm := h (e x) (e z) (e y) hle.le
  simp only [Equiv.symm_apply_apply, le_inv_mul_iff₀ (by positivity : 0 < 2 * C)]
    at hm
  have hd : 0 < dist z x := dist_pos.mpr (by
    rintro rfl
    rw [dist_self, mul_zero] at hle
    exact (not_lt_of_ge dist_nonneg) hle)
  linarith

end TopologyByExample
