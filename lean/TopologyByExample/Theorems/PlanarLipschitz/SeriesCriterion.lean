/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Series
import Mathlib.Tactic.Linarith

/-!
# A fixed point criterion for variable errors

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {r e : ℕ → ℝ}

/-- An additive error bound on a sequence of scales is enough if the
sum of the squared scales divided by the errors diverges. The bound
implies continuity automatically. -/
theorem fixed_of_divergent_series (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K)
    (hr : ∀ i, 0 < r i) (hd : ∀ i, 3 * r (i + 1) ≤ r i)
    (he : ∀ i, 0 < e i) (hs : ¬Summable fun i ↦ r i ^ 2 / e i)
    (h : ∀ᶠ i in atTop, ∀ x ∈ K, ∀ y ∈ K, dist x y < r i →
      dist (f x) (f y) ≤ dist x y + e i) :
    ∃ x ∈ K, f x = x := by
  have ht := summable_scales hr hd
  have hf : ContinuousOn f K := by
    intro x hx
    refine Metric.continuousWithinAt_iff.mpr fun ε hε ↦ ?_
    by_contra! hneg
    refine hs (ht.of_norm_bounded_eventually_nat ?_)
    filter_upwards [h, ht.tendsto_atTop_zero.eventually
      (eventually_lt_nhds (half_pos hε))] with i hi hi'
    obtain ⟨y, hy, hd', hfar⟩ := hneg _ (hr i)
    have hle : r i ≤ e i := by linarith [hi y hy x hx hd']
    rw [Real.norm_of_nonneg (div_nonneg (sq_nonneg _) (he _).le), div_le_iff₀ (he i), sq]
    exact mul_le_mul_of_nonneg_left hle (hr _).le
  by_contra! hn
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  exact hs (D.summable_excess hr hd he h)

end TopologyByExample.PlanarLipschitz
