/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Excess
public import TopologyByExample.Theorems.PlanarLipschitz.Subspaces
import Mathlib.Tactic.Linarith

/-!
# A fixed point theorem allowing quadratic expansion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {K : Set ℂ} {f : ℂ → ℂ} {M : ℝ}

/-- Every sufficiently small distance threshold admits a pair below
that threshold whose expansion exceeds M times its square. -/
theorem quadratic_expansion (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) (hM : 0 < M) :
    ∃ ε > 0, ∀ r > 0, r ≤ ε → ∃ x ∈ K, ∃ y ∈ K, dist x y < r ∧
      dist x y + M * r ^ 2 < dist (f x) (f y) := by
  obtain ⟨c, hp, ε, he, h⟩ := excess_product hk hc ho hf hm hn
  obtain ⟨ρ, hρ, hs⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp
    ((area_tends_to_zero hk).eventually (eventually_lt_nhds (div_pos hp hM)))
  refine ⟨min ε ρ, lt_min he hρ, ?_⟩
  intro r hr hr'
  obtain ⟨x, hx, y, hy, hd, hb⟩ := h r hr (hr'.trans (min_le_left _ _))
  refine ⟨x, hx, y, hy, hd, ?_⟩
  have ha := (lt_div_iff₀ hM).mp (hs (show r ∈ Ioc 0 ρ from
    ⟨hr, hr'.trans (min_le_right _ _)⟩))
  by_contra! hle
  have hd' : dist (f x) (f y) - dist x y ≤ M * r ^ 2 := by linarith
  refine hb.not_ge ((mul_le_mul_of_nonneg_left hd' measureReal_nonneg).trans ?_)
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right ha.le (sq_nonneg _)

/-- A quadratic error at arbitrarily small scales suffices, with
no prior continuity assumption. -/
theorem fixed_of_quadratic_scales (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hM : 0 < M)
    (h : ∀ ε > 0, ∃ r ∈ Ioc 0 ε,
      ∀ x ∈ K, ∀ y ∈ K, dist x y < r → dist (f x) (f y) ≤ dist x y + M * r ^ 2) :
    ∃ x ∈ K, f x = x := by
  have hf : ContinuousOn f K := by
    intro x hx
    refine Metric.continuousWithinAt_iff.mpr fun ε hε ↦ ?_
    obtain ⟨r, hr, hclose⟩ := h _ (lt_min (half_pos hε) (one_div_pos.mpr hM))
    have h₁ := hr.2.trans (min_le_left _ _)
    have h₂ := (le_div_iff₀ hM).mp (hr.2.trans (min_le_right _ _))
    refine ⟨r, hr.1, fun y hy hd ↦ ?_⟩
    linarith [hclose y hy x hx hd, mul_le_mul_of_nonneg_right h₂ hr.1.le]
  by_contra! hn
  obtain ⟨ε, he, hlarge⟩ := quadratic_expansion hk hc ho hf hm hn hM
  obtain ⟨r, hr, hsmall⟩ := h ε he
  obtain ⟨x, hx, y, hy, hd, hgt⟩ := hlarge r hr.1 hr.2
  exact hgt.not_ge (hsmall x hx y hy hd)

/-- A self-map may expand close pairs by a quadratic error in their
distance. The bound is only required near the diagonal. -/
theorem fixed_quadratic (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) {F : K → K} (hM : 0 ≤ M) {ε : ℝ} (he : 0 < ε)
    (h : ∀ x y : K, dist x y < ε →
      dist (F x) (F y) ≤ dist x y + M * dist x y ^ 2) :
    ∃ x, F x = x := by
  refine subtype_fixed (fixed_of_quadratic_scales hk hc ho (ambient_maps F)
    (show 0 < M + 1 by linarith) ?_)
  intro R hR
  let r := min R ε
  refine ⟨r, ⟨lt_min hR he, min_le_left _ _⟩, ?_⟩
  intro x hx y hy hd
  rw [ambient_apply F hx, ambient_apply F hy]
  refine (h ⟨x, hx⟩ ⟨y, hy⟩ (hd.trans_le (min_le_right _ _))).trans ?_
  exact add_le_add_right (mul_le_mul (by linarith) (pow_le_pow_left₀ dist_nonneg hd.le 2)
    (sq_nonneg _) (by linarith)) _

end TopologyByExample.PlanarLipschitz
