/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Area
public import TopologyByExample.Theorems.PlanarLipschitz.Perimeter
public import TopologyByExample.Theorems.PlanarLipschitz.Refining
import Mathlib.Tactic.Linarith

/-!
# Divergence of normalised area for arbitrary continuous maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ}

private theorem many_terms {c : ℝ} (hc : 0 < c) (M : ℝ) :
    ∃ n : ℕ, M ≤ c * ↑(n + 1) := by
  obtain ⟨n, hn⟩ := exists_nat_gt (M / c)
  have h := (div_lt_iff₀ hc).mp hn
  refine ⟨n, ?_⟩
  push_cast
  linarith

/-- No quantitative modulus is needed to force the area divided by the
width of the collar to tend to infinity. -/
theorem area_diverges (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    Tendsto (fun δ : ℝ ↦ volume.real (thickening δ K \ K) / δ) (𝓝[>] 0) atTop := by
  obtain ⟨c, hp, R, hr, h⟩ := area_per_scale hk hc ho hf hm hn
  refine tendsto_atTop.2 fun M ↦ ?_
  obtain ⟨n, hm'⟩ := many_terms hp M
  obtain ⟨_, r, hs, rfl, hb⟩ := many_scales hk hf hm hr n
  filter_upwards [Ioc_mem_nhdsGT hs.start] with δ hδ
  refine hm'.trans ((le_div_iff₀ hδ.1).mpr ?_)
  rw [mul_right_comm]
  exact h δ hδ.1 r hs hδ.2 _ hb

/-- Uniformly bounded length is impossible for arbitrarily close
enclosing frontiers. -/
theorem perimeter_diverges (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) (M : ℝ) :
    ∃ ε > 0, ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → K ⊆ U →
      frontier U ⊆ thickening ε K → ENNReal.ofReal M ≤ μH[1] (frontier U) := by
  obtain ⟨c, hp, R, hr, h⟩ := perimeter_per_scale hk hc ho hf hm hn
  obtain ⟨n, hm'⟩ := many_terms hp M
  obtain ⟨_, r, hs, rfl, hb⟩ := many_scales hk hf hm hr n
  exact ⟨r 0, hs.start, fun U hU hu hsub hfront ↦
    (ENNReal.ofReal_le_ofReal hm').trans (h r hs _ hb U hU hu hsub hfront)⟩

/-- A linear upper bound on the area along a sequence of shrinking
collars suffices for every continuous self-map to have a fixed point. -/
theorem fixed_of_linear_area (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) {M : ℝ}
    (h : ∃ᶠ δ in 𝓝[>] (0 : ℝ), volume.real (thickening δ K \ K) ≤ M * δ) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨δ, hδ, hp, hg⟩ := (h.and_eventually ((show ∀ᶠ δ in 𝓝[>] (0 : ℝ),
      0 < δ from self_mem_nhdsWithin).and
    ((area_diverges hk hc ho hf hm hn).eventually (eventually_gt_atTop M)))).exists
  exact hg.not_ge ((div_le_iff₀ hp).mpr hδ)

end TopologyByExample.PlanarLipschitz
