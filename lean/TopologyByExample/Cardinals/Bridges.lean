/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities

/-!
# Cardinal functions and qualitative properties

The countability tests here use the hereditary properties of the space.
For a discrete space the singletons witness the full cellularity and the
whole space witnesses the full extent. Both bounds use the infinite floor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Hereditary separability as a countable bound on hereditary density. -/
theorem hereditaryDensity_countable_iff :
    hereditaryDensity X = ℵ₀ ↔ HereditarilySeparableSpace X :=
  hereditaryDensity_eq_aleph0_iff.trans ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-- Hereditary Lindelöfness as a countable bound on the hereditary Lindelöf degree. -/
theorem hereditaryLindelof_countable_iff :
    hereditaryLindelof X = ℵ₀ ↔ HereditarilyLindelofSpace X := by
  rw [hereditaryLindelof_eq_aleph0_iff]
  exact ⟨fun h ↦ ⟨fun s _ ↦ isLindelof_iff_lindelofSpace.mpr (h s)⟩,
    fun _ s ↦ isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof s)⟩

/-- The singletons of a discrete space form a disjoint family of nonempty open sets. -/
theorem card_le_cellularity_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    card X ≤ cellularity X := by
  refine max_le (aleph0_le_cellularity X) ?_
  let f : X → Set X := fun x ↦ {x}
  rw [← Cardinal.mk_range_eq f singleton_injective]
  apply mk_le_cellularity
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_discrete _, singleton_nonempty _⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
    exact disjoint_singleton.mpr (fun e ↦ h (congrArg f e))

/-- A discrete space is itself closed and discrete. -/
theorem card_le_extent_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    card X ≤ extent X := by
  refine max_le (aleph0_le_extent X) ?_
  have hb : BddAbove {κ : Cardinal.{u} | ∃ D : Set X, IsClosed D ∧ DiscreteTopology D ∧ #D = κ} :=
    ⟨#X, by rintro _ ⟨D, _, _, rfl⟩; exact mk_set_le D⟩
  exact (le_csSup hb ⟨univ, isClosed_univ, inferInstance, mk_univ⟩).trans (le_max_right _ _)

/-- Bounding both arguments of the weight join law bounds the weight. -/
theorem weight_le_of_card_character {κ : Cardinal.{u}} (h : card X ≤ κ)
    (hχ : character X ≤ κ) : weight X ≤ κ :=
  (weight_le_max_card_character X).trans (max_le h hχ)

end TopologyByExample.Cardinals
