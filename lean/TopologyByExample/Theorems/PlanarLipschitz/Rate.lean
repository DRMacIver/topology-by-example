/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.InvariantScales
import Mathlib.Tactic.Linarith

/-!
# Converting scale counts to area and length bounds

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {u : ℝ → ℝ}

/-- For every upper bound on the scales, sufficiently small starting
scales admit at least a fixed positive multiple of the indicated count. -/
def CountBound (K : Set ℂ) (f : ℂ → ℂ) (u : ℝ → ℝ) : Prop :=
  ∀ ⦃R : ℝ⦄, 0 < R → ∃ b > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
    ∃ r : ℕ → ℝ, Scales K f r ∧ δ ≤ r 0 ∧
      ∃ n : ℕ, (∀ i < n, r i ≤ R) ∧ u δ ≤ b * n

/-- One rate of growth controls the collar area divided by width and
the length of every enclosing frontier for every invariant continuum. -/
theorem Displacement.invariant_growth (D : Displacement K f) (hu : CountBound K f u) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      ∀ S ⊆ K, IsCompact S → IsConnected S → MapsTo f S S →
        c * δ * u δ ≤ volume.real (thickening δ S \ S) ∧
        ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → S ⊆ U →
          frontier U ⊆ thickening δ S → ENNReal.ofReal (c * u δ) ≤ μH[1] (frontier U) := by
  obtain ⟨A, ha, R, hr, h⟩ := D.invariant_bounds
  obtain ⟨b, hb, ε, he, bound⟩ := hu hr
  let c := A / b
  have hc : 0 < c := div_pos ha hb
  refine ⟨c, hc, ε, he, ?_⟩
  intro δ hδ hδ' S hs hk hcon hm
  obtain ⟨r, s, hr', n, hR, hl⟩ := bound _ hδ hδ'
  have hl' : c * u δ ≤ A * n := by
    refine (mul_le_mul_of_nonneg_left hl hc.le).trans_eq ?_
    rw [← mul_assoc, show c * b = A from div_mul_cancel₀ _ hb.ne']
  obtain ⟨area, long⟩ := h S hs hk hcon hm r (s.restrict hs) n hR
  constructor
  · refine le_trans ?_ (area _ hδ hr')
    linarith [mul_le_mul_of_nonneg_left hl' hδ.le]
  intro U hU hU' hsub hfront
  exact (ENNReal.ofReal_le_ofReal hl').trans
    (long U hU hU' hsub (hfront.trans (thickening_mono hr' _)))

/-- Growth on a nonseparating plane continuum carrying a continuous
fixed-point-free self-map. -/
theorem growth_of_count (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x)
    (hu : CountBound K f u) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      c * δ * u δ ≤ volume.real (thickening δ K \ K) ∧
      ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → K ⊆ U →
        frontier U ⊆ thickening δ K → ENNReal.ofReal (c * u δ) ≤ μH[1] (frontier U) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  obtain ⟨c, hp, ε, he, h⟩ := D.invariant_growth hu
  exact ⟨c, hp, ε, he, fun δ hδ hδ' ↦ h δ hδ hδ' K (Subset.refl _) hk hc hm⟩

end TopologyByExample.PlanarLipschitz
