/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcSizeSpectrum
public import TopologyByExample.Theorems.ArcCardinalSpectrum

/-!
# The Hausdorff and countable cases of the dispersion spectra

Specialise the two spectra and record the exact cardinality in Evgenii Pavlov's
example containing both a closed discrete subspace of full size and a copy of βℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.ArcSize

/-- The neighbourhood-trace bound for dispersion sets of any cardinality. -/
theorem trace_bound {X : Type*} [TopologicalSpace X] [ArcConnectedSpace X] {D : Set X}
    (hd : IsTotallyDisconnected Dᶜ) : #X ≤ 2 ^ ((2 : Cardinal) ^ #D) := by
  refine (mk_le_of_injective (ArcDispersionTraces.injective hd)).trans_eq ?_
  rw [mk_set, mk_set]

/-- Requiring Hausdorffness and embedded arcs leaves the whole spectrum for
unique sequential limits and path connectedness unchanged. -/
theorem hausdorff_spectrum {μ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ) (κ : Cardinal.{0}) :
    (∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ T2Space X ∧
      ArcConnectedSpace X ∧ #X = κ ∧
      ∃ D : Set X, #D ≤ μ ∧ IsTotallyDisconnected Dᶜ) ↔
    𝔠 ≤ κ ∧ κ ≤ μ ^ ℵ₀ := by
  constructor
  · rintro ⟨X, t, hn, ht, ha, he, hd⟩
    exact (path_spectrum hμ κ).mp
      ⟨X, t, hn, inferInstance, ⟨fun h k ↦ tendsto_nhds_unique h k⟩, he, hd⟩
  · rintro ⟨lo, hi⟩
    obtain ⟨X, t, ht, ha, hX, hd, -⟩ := exists_hausdorff hμ lo hi
    have : Infinite X := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans (lo.trans_eq hX.symm))
    exact ⟨X, t, inferInstance, ht, ha, hX, hd⟩

/-- With countable dispersion, the path connected spectrum under unique
sequential limits consists of exactly one cardinal. -/
theorem countable_path_spectrum (κ : Cardinal.{0}) :
    (∃ (X : Type) (_ : TopologicalSpace X), Nontrivial X ∧ PathPreconnectedSpace X ∧
      UniqueSequentialLimitsSpace X ∧ #X = κ ∧ HasCountableDispersionSet X) ↔ κ = 𝔠 := by
  constructor
  · rintro ⟨X, t, hn, ha, hu, rfl, hd⟩
    exact DispersionPathDensity.path_card
  · rintro rfl
    obtain ⟨X, t, hn, ha, hu, he, D, hc, hd⟩ := (path_spectrum (μ := ℵ₀) le_rfl 𝔠).mpr
      ⟨le_rfl, aleph0_power_aleph0.ge⟩
    exact ⟨X, t, hn, ha, hu, he, ⟨D, le_aleph0_iff_set_countable.mp hc, hd⟩⟩

/-- The binary endpoint example has the largest possible cardinality and
attains it on a closed discrete subspace. -/
theorem binary :
    ∃ (X : Type) (_ : TopologicalSpace X), ArcConnectedSpace X ∧
      HasCountableDispersionSet X ∧ #X = 2 ^ 𝔠 ∧ ContainsBetaNat X ∧
      ¬ LindelofSpace X ∧ ¬ WeightAtMostContinuum X ∧
      ∃ (Y : Type) (_ : TopologicalSpace Y), DiscreteTopology Y ∧ #Y = 2 ^ 𝔠 ∧
        ∃ f : Y → X, IsClosedEmbedding f := by
  obtain ⟨X, t, ha, hd, hb, hl, hw, Y, s, hy, he, f, hf⟩ := BranchEndpoints.witness
  exact ⟨X, t, ha, hd, ArcDispersionTraces.bound.antisymm
    (he.ge.trans (mk_le_of_injective hf.injective)), hb, hl, hw, Y, s, hy, he, f, hf⟩

end TopologyByExample.ArcSize
