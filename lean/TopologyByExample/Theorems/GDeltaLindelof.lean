/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.GDeltaLindelof
public import TopologyByExample.Theorems.PSpaceGroupable
public import TopologyByExample.Theorems.GammaJordan
public import TopologyByExample.Theorems.AlsterConsequences
public import TopologyByExample.Theorems.FunctionallyCountable

/-!
# Spaces with Lindelöf Gδ modification

The Lindelöf P-space theorems apply to the modification.
Passing to the original topology gives the γ and Alster properties.
Continuous images with Gδ points are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.LindelofGDeltaModification

open Cardinals GDeltaModification SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An equivalent test using only the original topology. -/
theorem iff_covers : LindelofGDeltaModification X ↔
    ∀ G : Set (Set X), (∀ A ∈ G, IsGδ A) → ⋃₀ G = univ →
      ∃ D ⊆ G, D.Countable ∧ ⋃₀ D = univ := by
  rw [← gdeltaLindelofDegree_eq_aleph0_iff, le_antisymm_iff,
    and_iff_left (aleph0_le_gdeltaLindelofDegree X), gdeltaLindelofDegree_le_iff le_rfl]
  simp only [mk_le_aleph0_iff, countable_coe_iff]

/-- Continuous images preserve Lindelöfness of the Gδ modification. -/
theorem image (h : LindelofGDeltaModification X) {f : X → Y} (hf : Continuous f)
    (hs : Surjective f) : LindelofGDeltaModification Y := by
  refine LindelofSpace.of_continuous_surjective (continuous_map hf) ?_
  rintro ⟨y⟩
  obtain ⟨x, rfl⟩ := hs y
  exact ⟨⟨x⟩, rfl⟩

/-- Invariance under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    LindelofGDeltaModification X ↔ LindelofGDeltaModification Y :=
  ⟨fun h ↦ image h e.continuous e.surjective,
    fun h ↦ image h e.symm.continuous e.symm.surjective⟩

/-- A Lindelöf P-space has Lindelöf modification. -/
theorem of_pSpace [PSpace X] [LindelofSpace X] : LindelofGDeltaModification X :=
  LindelofSpace.of_continuous_surjective (homeomorph X).symm.continuous
    (homeomorph X).symm.surjective

/-- Countability suffices. -/
theorem of_countable [Countable X] : LindelofGDeltaModification X :=
  gdeltaLindelofDegree_eq_aleph0_iff.mp (((gdeltaLindelofDegree_le_size X).trans
    (max_le le_rfl mk_le_aleph0)).antisymm (aleph0_le_gdeltaLindelofDegree X))

/-- Gδ points make countability necessary. -/
theorem countable (h : LindelofGDeltaModification X) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    Countable X := by
  apply mk_le_aleph0_iff.mp
  rw [← gdeltaLindelofDegree_eq_aleph0_iff.mpr h, gdeltaLindelofDegree_of_gdeltaPoints hg]
  exact le_max_right _ _

/-- In particular all real images are countable. -/
theorem functionallyCountable (h : LindelofGDeltaModification X) :
    FunctionallyCountable X := by
  intro f hf
  have hi := image h hf.rangeFactorization rangeFactorization_surjective
  exact countable_coe_iff.mp (countable hi fun _ ↦ isClosed_singleton.isGδ)

/-- Lindelöfness of the modification implies the Alster property. -/
theorem alster (h : LindelofGDeltaModification X) : Alster X :=
  (Alster.of_pSpace (X := GDeltaModification X)).image continuous_val surjective

/-- Lindelöfness of the modification implies the Gerlits–Nagy γ property. -/
theorem omegaGamma (h : LindelofGDeltaModification X) : OmegaGamma X :=
  (PSpace.omegaGamma (X := GDeltaModification X)).of_surjective continuous_val surjective

/-- The operator form of the covering condition. -/
theorem operator_iff : LindelofSpace (GDeltaModification X) ↔
    LindelofGDeltaModification X := Iff.rfl

end TopologyByExample.LindelofGDeltaModification
