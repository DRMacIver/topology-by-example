/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Excess
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith

/-!
# A trade-off between excess expansion and collar area

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {K : Set ℂ} {f : ℂ → ℂ} {M p d : ℝ}

private theorem continuous_of_power_error (hp : 1 ≤ p) (hM : 0 ≤ M) (hd : 0 < d)
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y < d →
      dist (f x) (f y) ≤ dist x y + M * dist x y ^ p) : ContinuousOn f K := by
  intro x hx
  refine Metric.continuousWithinAt_iff.mpr fun ε he ↦ ?_
  have hm : 0 < 1 + M := by linarith
  refine ⟨min d (min 1 (ε / (1 + M))), lt_min hd (lt_min zero_lt_one (div_pos he hm)), ?_⟩
  intro y hy hdist
  obtain ⟨hd', hr⟩ := lt_min_iff.mp hdist
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hr
  have hpow := Real.rpow_le_self_of_le_one dist_nonneg h₁.le hp
  linarith [h _ hy _ hx hd', mul_le_mul_of_nonneg_left hpow hM, (lt_div_iff₀ hm).mp h₂]

/-- A bound of order p on the excess of the image distance only
requires a collar area smaller than order 2 − p along one sequence. -/
theorem fixed_power_error (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hp : 1 ≤ p)
    (hM : 0 ≤ M) (hd : 0 < d)
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y < d →
      dist (f x) (f y) ≤ dist x y + M * dist x y ^ p)
    (ha : ∀ b > 0, ∃ᶠ r in 𝓝[>] (0 : ℝ),
      volume.real (thickening r K \ K) ≤ b * r ^ (2 - p)) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨c, hp', ε, he, hlarge⟩ :=
    excess_product hk hc ho (continuous_of_power_error hp hM hd h) hm hn
  have hpos : 0 < M + 1 := by linarith
  let b := c / (M + 1)
  have hb : 0 < b := div_pos hp' hpos
  obtain ⟨r, ha', hr, hr'⟩ :=
    ((ha b hb).and_eventually (Ioc_mem_nhdsGT (lt_min he hd))).exists
  obtain ⟨x, hx, y, hy, hd', hgt⟩ := hlarge r hr (hr'.trans (min_le_left _ _))
  have hle : dist (f x) (f y) - dist x y ≤ (M + 1) * r ^ p := by
    have hl := h x hx y hy (hd'.trans_le (hr'.trans (min_le_right _ _)))
    have hpow := Real.rpow_le_rpow dist_nonneg hd'.le (zero_le_one.trans hp)
    linarith [mul_le_mul_of_nonneg_left hpow hM, Real.rpow_pos_of_pos hr p]
  refine hgt.not_ge ((mul_le_mul_of_nonneg_left hle measureReal_nonneg).trans ?_)
  refine (mul_le_mul_of_nonneg_right ha'
    (mul_pos hpos (Real.rpow_pos_of_pos hr p)).le).trans_eq ?_
  rw [mul_mul_mul_comm, ← Real.rpow_add hr, sub_add_cancel,
    show b * (M + 1) = c from div_mul_cancel₀ _ hpos.ne', Real.rpow_two]

end TopologyByExample.PlanarLipschitz
