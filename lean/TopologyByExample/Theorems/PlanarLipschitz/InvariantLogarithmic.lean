/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Logarithmic
public import TopologyByExample.Theorems.PlanarLipschitz.Holder

/-!
# Logarithmic estimates for every invariant subcontinuum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {L p : ℝ≥0}

/-- The logarithmic obstruction applies with common constants to all
invariant subcontinua, whether or not they separate the plane. -/
theorem invariant_logarithmic (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : LipschitzOnWith L f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      ∀ S ⊆ K, IsCompact S → IsConnected S → MapsTo f S S →
        c * δ * Real.log (1 / δ) ≤ volume.real (thickening δ S \ S) ∧
        ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → S ⊆ U →
          frontier U ⊆ thickening δ S →
            ENNReal.ofReal (c * Real.log (1 / δ)) ≤ μH[1] (frontier U) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf.continuousOn hm hn
  exact D.invariant_growth (fun _ hR ↦ lipschitz_scales hf hR)

/-- The corresponding double logarithmic obstruction for a positive
Hölder exponent is also uniform over invariant subcontinua. -/
theorem invariant_holder (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : HolderOnWith L p f K) (hp : 0 < p) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      ∀ S ⊆ K, IsCompact S → IsConnected S → MapsTo f S S →
        c * δ * Real.log (Real.log (1 / δ)) ≤ volume.real (thickening δ S \ S) ∧
        ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → S ⊆ U →
          frontier U ⊆ thickening δ S →
            ENNReal.ofReal (c * Real.log (Real.log (1 / δ))) ≤ μH[1] (frontier U) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C (hf.continuousOn hp) hm hn
  exact D.invariant_growth (holder_scales hk hm hf hp)

/-- The invariant set may be chosen separately at each scale. -/
theorem fixed_of_small_invariant (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : LipschitzOnWith L f K) (hm : MapsTo f K K)
    (h : ∀ c > 0, ∀ ε > 0, ∃ δ ∈ Ioc 0 ε, ∃ S ⊆ K,
      IsCompact S ∧ IsConnected S ∧ MapsTo f S S ∧
        volume.real (thickening δ S \ S) < c * δ * Real.log (1 / δ)) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨c, hp, ε, he, hlow⟩ := invariant_logarithmic hk hc ho hf hm hn
  obtain ⟨δ, hδ, S, hs, hk', hc', hi, hsmall⟩ := h c hp ε he
  exact hsmall.not_ge (hlow δ hδ.1 hδ.2 S hs hk' hc' hi).1

end TopologyByExample.PlanarLipschitz
