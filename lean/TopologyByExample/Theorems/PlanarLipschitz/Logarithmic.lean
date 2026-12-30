/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Rate
public import TopologyByExample.Theorems.PlanarLipschitz.Geometric
public import Mathlib.Order.LiminfLimsup

/-!
# Logarithmic area and length obstructions for Lipschitz maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {L : ℝ≥0}

/-- A fixed-point-free Lipschitz self-map forces a logarithmic lower bound
for the area of every sufficiently thin collar divided by its width. -/
theorem log_area (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : LipschitzOnWith L f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      c * δ * Real.log (1 / δ) ≤ volume.real (thickening δ K \ K) := by
  obtain ⟨c, hp, ε, he, h⟩ := growth_of_count hk hc ho hf.continuousOn hm hn
    (u := fun δ ↦ Real.log (1 / δ)) (fun _ hR ↦ lipschitz_scales hf hR)
  exact ⟨c, hp, ε, he, fun δ hδ hδ' ↦ (h δ hδ hδ').1⟩

/-- A logarithmic Hausdorff length lower bound holds for any bounded open
enclosure of the continuum whose frontier is close to it. -/
theorem log_perimeter (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : LipschitzOnWith L f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → K ⊆ U →
        frontier U ⊆ thickening δ K →
          ENNReal.ofReal (c * Real.log (1 / δ)) ≤ μH[1] (frontier U) := by
  obtain ⟨c, hp, ε, he, h⟩ := growth_of_count hk hc ho hf.continuousOn hm hn
    (u := fun δ ↦ Real.log (1 / δ)) (fun _ hR ↦ lipschitz_scales hf hR)
  exact ⟨c, hp, ε, he, fun δ hδ hδ' ↦ (h δ hδ hδ').2⟩

/-- The lower limit is taken in the extended nonnegative reals so that
a ratio diverging to infinity is allowed. -/
theorem positive_liminf (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : LipschitzOnWith L f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    0 < liminf (fun δ : ℝ ↦ volume (thickening δ K \ K) /
      ENNReal.ofReal (δ * Real.log (1 / δ))) (𝓝[>] 0) := by
  obtain ⟨c, hp, ε, he, h⟩ := log_area hk hc ho hf hm hn
  refine lt_of_lt_of_le (ENNReal.ofReal_pos.mpr hp) (le_liminf_of_le (by isBoundedDefault) ?_)
  filter_upwards [Ioc_mem_nhdsGT he, Ioo_mem_nhdsGT (zero_lt_one' ℝ)] with δ hδ hδ'
  have hd := mul_pos hδ.1 (Real.log_pos (one_lt_div hδ.1 |>.mpr hδ'.2))
  rw [ENNReal.le_div_iff_mul_le (Or.inl (ENNReal.ofReal_pos.mpr hd).ne')
    (Or.inl ENNReal.ofReal_ne_top), ← ENNReal.ofReal_mul hp.le, ← mul_assoc]
  exact (ENNReal.ofReal_le_iff_le_toReal
    (measure_ne_top_of_subset sdiff_subset hk.isBounded.thickening.measure_lt_top.ne)).mpr
      (h _ hδ.1 hδ.2)

/-- If the lower limit vanishes, every Lipschitz self-map has a fixed point. -/
theorem fixed_of_small_area (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : LipschitzOnWith L f K) (hm : MapsTo f K K)
    (h : liminf (fun δ : ℝ ↦ volume (thickening δ K \ K) /
      ENNReal.ofReal (δ * Real.log (1 / δ))) (𝓝[>] 0) = 0) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  exact (positive_liminf hk hc ho hf hm hn).ne' h

end TopologyByExample.PlanarLipschitz
