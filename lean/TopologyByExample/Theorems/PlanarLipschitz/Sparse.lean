/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.MetricMaps
public import TopologyByExample.Theorems.PlanarLipschitz.Approximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Fixed points from approximation by short connected sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal NNReal

variable {K : Set ℂ} {f : K → K} {L : ℝ≥0} {ι : Type*}

/-- A Lipschitz counterexample forces every finite family of connected
sets approximating the frontier to have large total length, when each
set contributes at least the scale of the approximation. -/
theorem log_approximation (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : LipschitzWith L f) (hn : ∀ x, f x ≠ x) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε → ∀ (F : Finset ι) (A : ι → Set ℂ),
      (∀ i ∈ F, IsCompact (A i) ∧ IsPreconnected (A i) ∧ μH[1] (A i) ≠ ∞) →
      frontier K ⊆ ⋃ i ∈ F, thickening δ (A i) →
        c * Real.log (1 / δ) ≤ ∑ i ∈ F, max δ ((μH[1] : Measure ℂ).real (A i)) := by
  have hn' : ∀ x ∈ K, ambient f x ≠ x := by
    intro x hx he
    exact hn ⟨x, hx⟩ (Subtype.ext (by simpa only [ambient_apply f hx] using he))
  obtain ⟨b, hb, ε, he, h⟩ := log_area hk hc ho (ambient_lipschitz hf) (ambient_maps f) hn'
  have hp : 0 < 16 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  refine ⟨b / (16 * Real.pi), div_pos hb hp, ε, he, ?_⟩
  intro δ hδ hδ' F A ha hcov
  rw [div_mul_eq_mul_div, div_le_iff₀ hp]
  apply le_of_mul_le_mul_right _ hδ
  linarith [(h _ hδ hδ').trans (area_of_approximation F A hδ ha hcov)]

/-- Arbitrarily accurate approximations by finite unions of connected
sets with sublogarithmic total length force a fixed point. -/
theorem fixed_of_approximation (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : LipschitzWith L f)
    (h : ∀ c > 0, ∀ ε > 0, ∃ δ ∈ Ioc 0 ε, ∃ (F : Finset ι) (A : ι → Set ℂ),
      (∀ i ∈ F, IsCompact (A i) ∧ IsPreconnected (A i) ∧ μH[1] (A i) ≠ ∞) ∧
      frontier K ⊆ ⋃ i ∈ F, thickening δ (A i) ∧
        ∑ i ∈ F, max δ ((μH[1] : Measure ℂ).real (A i)) < c * Real.log (1 / δ)) :
    ∃ x, f x = x := by
  by_contra! hn
  obtain ⟨c, hc', ε, he, hlow⟩ := log_approximation (ι := ι) hk hc ho hf hn
  obtain ⟨δ, hδ, F, A, ha, hcov, hs⟩ := h c hc' ε he
  exact hs.not_ge (hlow δ hδ.1 hδ.2 F A ha hcov)

end TopologyByExample.PlanarLipschitz
