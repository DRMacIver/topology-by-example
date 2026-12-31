/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Progression
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# Geometric progressions of controlled scales

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open scoped NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {L : ℝ≥0} {δ q R : ℝ}

/-- The ratio must accommodate both the factor of two for the separated
layers and the change in distances under the map. -/
theorem geometric_scales (hf : LipschitzOnWith L f K) (hδ : 0 < δ)
    (hq : 2 ≤ q) (hL : 4 * (L : ℝ) ≤ q) :
    Scales K f (fun i ↦ q ^ i * δ) := by
  have hq' : 0 < q := by linarith
  have hp (i : ℕ) := mul_pos (pow_pos hq' i) hδ
  refine ⟨by rwa [pow_zero, one_mul], ?_, ?_⟩
  · intro i
    rw [pow_succ', mul_assoc]
    exact mul_le_mul_of_nonneg_right hq (hp i).le
  intro i x hx y hy hxy
  rw [pow_succ', mul_assoc]
  refine le_trans (hf.dist_le_mul x hx y hy) ?_
  have hd := mul_le_mul_of_nonneg_left hxy.le L.coe_nonneg
  linarith [mul_le_mul_of_nonneg_right hL (hp i).le]

/-- Up to the first scale beyond R, a geometric progression contains
at least a constant times the logarithm of the inverse starting scale. -/
theorem geometric_count (hq : 1 < q) (hR : 0 < R) (hδ : 0 < δ)
    (hδ' : δ ≤ R ^ 2) :
    ∃ n : ℕ, (∀ i < n, q ^ i * δ ≤ R) ∧
      Real.log (1 / δ) ≤ 2 * Real.log q * n := by
  have he := pow_unbounded_of_one_lt (R / δ) hq
  refine ⟨Nat.find he, fun i hi ↦ (le_div_iff₀ hδ).mp (not_lt.mp (Nat.find_min he hi)), ?_⟩
  have h₁ := Real.log_lt_log (div_pos hR hδ) (Nat.find_spec he)
  have h₂ := Real.log_le_log hδ hδ'
  rw [Real.log_div hR.ne' hδ.ne', Real.log_pow] at h₁
  rw [Real.log_pow, Nat.cast_ofNat] at h₂
  rw [Real.log_div one_ne_zero hδ.ne', Real.log_one]
  linarith

/-- A Lipschitz map supplies controlled scales starting at every sufficiently
small radius, with a uniform logarithmic lower bound for their number. -/
theorem lipschitz_scales (hf : LipschitzOnWith L f K) (hR : 0 < R) :
    ∃ b > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      ∃ r : ℕ → ℝ, Scales K f r ∧ δ ≤ r 0 ∧
        ∃ n : ℕ, (∀ i < n, r i ≤ R) ∧ Real.log (1 / δ) ≤ b * n := by
  let q := max 2 (4 * (L : ℝ))
  have hq : 2 ≤ q := le_max_left _ _
  have hq' : 1 < q := by linarith
  refine ⟨2 * Real.log q, by linarith [Real.log_pos hq'], R ^ 2, pow_pos hR _, ?_⟩
  intro δ hδ hδ'
  exact ⟨_, geometric_scales hf hδ hq (le_max_right _ _), by simp,
    geometric_count hq' hR hδ hδ'⟩

end TopologyByExample.PlanarLipschitz
