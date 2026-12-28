/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Classification
public import TopologyByExample.Theorems.Banach.BanachPowers

/-!
# Topological classification of real continuous function spaces

For infinite compact Hausdorff domains the complete invariant is weight.
For scattered compacta of arbitrary rank it is the cardinality of the domain,
including in finite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.BanachCK

open Cardinals Banach Cardinal Module

universe u v w z

variable {K : Type u} {L : Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]

/-- For infinite compacta, equality of weights is necessary and sufficient. -/
theorem homeomorph_iff_weight_eq [Infinite K] [Infinite L] :
    Nonempty (C(K, ℝ) ≃ₜ C(L, ℝ)) ↔ lift.{v} (weight K) = lift.{u} (weight L) := by
  rw [homeomorph_iff_lift_density_eq infiniteDimensional_continuousMap_real
    infiniteDimensional_continuousMap_real, density_continuousMap_real, density_continuousMap_real]

/-- Classification including finite and empty compacta. -/
theorem continuousMap_real_homeomorph_iff :
    Nonempty (C(K, ℝ) ≃ₜ C(L, ℝ)) ↔
      (Finite K ∧ Finite L ∧ Nonempty (K ≃ L)) ∨
      (Infinite K ∧ Infinite L ∧ lift.{v} (weight K) = lift.{u} (weight L)) := by
  constructor
  · rintro ⟨e⟩
    exact (dimensions_continuousMap_real e).imp_right fun ⟨hk, hl⟩ ↦
      ⟨hk, hl, homeomorph_iff_weight_eq.mp ⟨e⟩⟩
  rintro (⟨hk, hl, ⟨e⟩⟩ | ⟨hk, hl, h⟩)
  · exact banach_homeomorph_iff_lift.mpr (.inl ⟨finiteDimensional_continuousMap_real_iff.mpr hk,
      finiteDimensional_continuousMap_real_iff.mpr hl, by
        rw [finrank_continuousMap_real, finrank_continuousMap_real, Nat.card_congr e]⟩)
  exact homeomorph_iff_weight_eq.mpr h

/-- The homeomorphism type on scattered compacta of arbitrary Cantor–Bendixson rank. -/
theorem homeomorph_iff_of_scattered [ScatteredSpace K] [ScatteredSpace L] :
    Nonempty (C(K, ℝ) ≃ₜ C(L, ℝ)) ↔ Nonempty (K ≃ L) := by
  refine ⟨fun ⟨e⟩ ↦ nonempty_equiv_of_homeomorph e, fun ⟨e⟩ ↦ ?_⟩
  rcases finite_or_infinite K with hk | hk
  · exact continuousMap_real_homeomorph_iff.mpr (.inl ⟨hk, Finite.of_equiv K e, ⟨e⟩⟩)
  have : Infinite L := Infinite.of_injective _ e.injective
  rw [homeomorph_iff_weight_eq, weight_eq_card_of_scattered, weight_eq_card_of_scattered,
    card_eq_mk, card_eq_mk]
  exact lift_mk_eq'.mpr ⟨e⟩

/-- Every nonempty countable power of the real functions on an infinite
compactum is homeomorphic to the original space. -/
theorem continuousMap_power [Infinite K] (I : Type*) [Countable I] [Nonempty I] :
    Nonempty ((I → C(K, ℝ)) ≃ₜ C(K, ℝ)) :=
  banach_homeomorph_power infiniteDimensional_continuousMap_real I

/-- All Cartesian powers are basically homogeneous, regardless of the weight
or the scattered height of the infinite compactum. -/
theorem basicallyHomogeneous_power (K : Type*) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [Infinite K] (I : Type*) : BasicallyHomogeneous (I → C(K, ℝ)) :=
  basicallyHomogeneous_banach_power infiniteDimensional_continuousMap_real I

end TopologyByExample.BanachCK
