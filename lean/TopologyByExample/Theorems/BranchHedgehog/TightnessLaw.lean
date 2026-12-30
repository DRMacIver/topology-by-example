/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.TightnessLower
public import TopologyByExample.Theorems.BranchHedgehog.TightnessUpper

/-!
# The k-cover characterization of compact-open tightness

The bounds agree for completely regular sources and metric
targets containing a nonconstant path. Real-valued maps give
the countable characterization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal Cardinals CoverGames
open scoped unitInterval

universe u

theorem tightness_characterization {X Y : Type u} [TopologicalSpace X]
    [CompletelyRegularSpace X] [PseudoMetricSpace Y] {γ : I → Y} (hγ : Continuous γ)
    {V : Set Y} (hv : IsOpen V) (h₀ : γ 0 ∈ V) (h₁ : γ 1 ∉ V)
    {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    tightness C(X, Y) ≤ κ ↔
      ∀ A : Set (Set X), Legal .compact A → ∃ B ⊆ A, #B ≤ κ ∧ Covers .compact B := by
  refine ⟨fun h _ ha ↦ ?_, tightness_of_small_subcovers hκ⟩
  obtain ⟨B, hb, hc, ht⟩ := subcover_le_tightness hγ hv h₀ h₁ ha
  exact ⟨B, hb, hc.trans h, ht⟩

theorem countable_tightness_real {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X] :
    CountablyTightSpace C(X, ℝ) ↔ CountableSubcover .compact X := by
  rw [← tightness_eq_aleph0_iff, le_antisymm_iff,
    and_iff_left (aleph0_le_tightness _),
    tightness_characterization (γ := fun t : I ↦ t.val) continuous_subtypeVal
      (isOpen_Iio (a := (1 : ℝ))) zero_lt_one (lt_irrefl (1 : ℝ)) le_rfl]
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

end TopologyByExample.BranchHedgehog
