/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupSums

/-!
# Sums separated by the existence of compact neighbourhoods

The weak form of local compactness on one summand suffices to make that
summand invariant if the other is nowhere locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.CompactNeighbourhoodSums

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The points with compact neighbourhoods form the first summand. -/
theorem invariant [WeaklyLocallyCompactSpace X] [NowhereLocallyCompactSpace Y]
    (h : X ⊕ Y ≃ₜ X ⊕ Y) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_image_inl_subset ?_ h
  rintro e _ ⟨_, ⟨x, rfl⟩, rfl⟩
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have h₁ : e '' (Sum.inl '' K) ∈ 𝓝 (e (Sum.inl x)) :=
    e.isOpenMap.image_mem_nhds (isOpenMap_inl.image_mem_nhds hx)
  have h₂ : IsCompact (e '' (Sum.inl '' K)) := (hk.image continuous_inl).image e.continuous
  cases he : e (Sum.inl x) with
  | inl z => exact mem_range_self z
  | inr y =>
    rw [he] at h₁
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance y
      ⟨_, continuous_inr.continuousAt h₁, IsClosedEmbedding.inr.isCompact_preimage h₂⟩).elim

/-- A weakly locally compact first summand and a nowhere locally compact second one. -/
abbrev Base (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  WeaklyLocallyCompactSpace X → NowhereLocallyCompactSpace Y → P

/-- Algebraic, compact-open and orbit properties of the invariant sum. -/
theorem laws :
    Base X Y (FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup Y →
      FiniteHomeomorphismGroup (X ⊕ Y)) ∧
    Base X Y (CountableHomeomorphismGroup X → CountableHomeomorphismGroup Y →
      CountableHomeomorphismGroup (X ⊕ Y)) ∧
    Base X Y (AbelianHomeomorphismGroup X → AbelianHomeomorphismGroup Y →
      AbelianHomeomorphismGroup (X ⊕ Y)) ∧
    Base X Y (TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup Y →
      TorsionHomeomorphismGroup (X ⊕ Y)) ∧
    Base X Y (CompactOpenHomeoGroup X → CompactOpenHomeoGroup Y →
      CompactOpenHomeoGroup (X ⊕ Y)) ∧
    Base X Y (HomeomorphismFixedPointProperty X → HomeomorphismFixedPointProperty (X ⊕ Y)) ∧
    Base X Y (HomeomorphismFixedPointProperty Y → HomeomorphismFixedPointProperty (X ⊕ Y)) ∧
    Base X Y (FinitelyManyOrbitsSpace (X ⊕ Y) → FinitelyManyOrbitsSpace X) ∧
    Base X Y (FinitelyManyOrbitsSpace (X ⊕ Y) → FinitelyManyOrbitsSpace Y) ∧
    Base X Y (OpenOrbitsSpace (X ⊕ Y) → OpenOrbitsSpace X) ∧
    Base X Y (OpenOrbitsSpace (X ⊕ Y) → OpenOrbitsSpace Y) ∧
    Base X Y (SeparableSpace X → SeparableSpace Y → CountableDenseHomogeneousSpace (X ⊕ Y) →
      CountableDenseHomogeneousSpace X) ∧
    Base X Y (SeparableSpace X → SeparableSpace Y → CountableDenseHomogeneousSpace (X ⊕ Y) →
      CountableDenseHomogeneousSpace Y) :=
  ⟨fun _ _ _ _ ↦ sum_finiteHomeo_of_inv invariant,
   fun _ _ _ _ ↦ sum_countableHomeo_of_inv invariant,
   fun _ _ _ _ ↦ sum_abelian_of_inv invariant,
   fun _ _ _ _ ↦ sum_torsion_of_inv invariant,
   fun _ _ _ _ ↦ sum_compactOpenHomeoGroup_of_inv invariant,
   fun _ _ _ ↦ sum_hfpp_of_left_of_inv invariant,
   fun _ _ _ ↦ sum_hfpp_of_right_of_inv invariant,
   fun _ _ _ ↦ (sum_finitelyManyOrbits_reflects_of_inv (X := X) (Y := Y) invariant).1,
   fun _ _ _ ↦ (sum_finitelyManyOrbits_reflects_of_inv (X := X) (Y := Y) invariant).2,
   fun _ _ _ ↦ (sum_openOrbits_reflects_of_inv (X := X) (Y := Y) invariant).1,
   fun _ _ _ ↦ (sum_openOrbits_reflects_of_inv (X := X) (Y := Y) invariant).2,
   fun _ _ _ _ h ↦ ((sum_cdh_iff_of_inv invariant).mp h).1,
   fun _ _ _ _ h ↦ ((sum_cdh_iff_of_inv invariant).mp h).2⟩

end TopologyByExample.HomeoGroups.CompactNeighbourhoodSums
