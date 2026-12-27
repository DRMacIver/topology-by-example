/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.DimensionClassification
public import TopologyByExample.Theorems.Banach.ContinuousMap
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# The finite cases in the classification of function spaces

Finite Hausdorff K give finite-dimensional continuous function spaces of
dimension exactly the size of K. Combining this with the classification
of separable Banach spaces distinguishes all finite cases and identifies
all the infinite cases for compact metrizable domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace Module

namespace TopologyByExample.BanachCK

open Banach

/-- Forgetting continuity on a discrete space is a linear equivalence. -/
def equivFnOfDiscrete (K E : Type*) [TopologicalSpace K] [DiscreteTopology K]
    [NormedAddCommGroup E] [NormedSpace ℝ E] : C(K, E) ≃ₗ[ℝ] (K → E) where
  toEquiv := ContinuousMap.equivFnOfDiscrete
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]

/-- A real continuous function space on a compact Hausdorff domain is finite-dimensional
exactly when the domain is finite. -/
theorem finiteDimensional_continuousMap_real_iff : FiniteDimensional ℝ C(K, ℝ) ↔ Finite K := by
  constructor
  · exact fun h ↦ not_infinite_iff_finite.mp fun _ ↦ infiniteDimensional_continuousMap_real h
  intro h
  let e := equivFnOfDiscrete K ℝ
  exact FiniteDimensional.of_injective e.toLinearMap e.injective

omit [CompactSpace K] in
/-- The dimension on a finite Hausdorff space counts the points. -/
theorem finrank_continuousMap_real [Finite K] : finrank ℝ C(K, ℝ) = Nat.card K := by
  let := Fintype.ofFinite K
  rw [(equivFnOfDiscrete K ℝ).finrank_eq, finrank_pi, Nat.card_eq_fintype_card]

/-- If the function spaces are homeomorphic, the domains are either both
infinite or both finite with the same number of points. -/
theorem dimensions_continuousMap_real (e : C(K, ℝ) ≃ₜ C(L, ℝ)) :
    (Finite K ∧ Finite L ∧ Nonempty (K ≃ L)) ∨ (Infinite K ∧ Infinite L) := by
  have h := dimensions_of_homeomorph e
  rw [finiteDimensional_continuousMap_real_iff, finiteDimensional_continuousMap_real_iff,
    not_finite_iff_infinite, not_finite_iff_infinite] at h
  rcases h with ⟨hk, hl, he⟩ | h
  · let := Fintype.ofFinite K
    let := Fintype.ofFinite L
    rw [finrank_continuousMap_real, finrank_continuousMap_real,
      Nat.card_eq_fintype_card, Nat.card_eq_fintype_card] at he
    exact Or.inl ⟨hk, hl, Fintype.card_eq.mp he⟩
  exact Or.inr h

/-- Complete homeomorphism classification of real continuous function spaces
on compact metrizable spaces. -/
theorem homeomorph_iff_of_metrizable [MetrizableSpace K] [MetrizableSpace L] :
    Nonempty (C(K, ℝ) ≃ₜ C(L, ℝ)) ↔
      (Finite K ∧ Finite L ∧ Nonempty (K ≃ L)) ∨ (Infinite K ∧ Infinite L) := by
  refine ⟨fun ⟨e⟩ ↦ dimensions_continuousMap_real e, ?_⟩
  rintro (⟨hk, hl, ⟨e⟩⟩ | ⟨hk, hl⟩)
  · exact Banach.homeomorph_iff.mpr (.inl ⟨finiteDimensional_continuousMap_real_iff.mpr hk,
      finiteDimensional_continuousMap_real_iff.mpr hl, by
        rw [finrank_continuousMap_real, finrank_continuousMap_real, Nat.card_congr e]⟩)
  exact andersonKadec infiniteDimensional_continuousMap_real infiniteDimensional_continuousMap_real

end TopologyByExample.BanachCK
