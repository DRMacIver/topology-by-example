/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
public import TopologyByExample.Operators.WedgeCutPoint
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Bridge transfers for cut points and countable decompositions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open PolishSpaces

/-- Deleting the midpoint separates the two nonempty arms. -/
theorem midpoint_separates (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    ¬IsPreconnected ({glue}ᶜ : Set (Space a b)) := by
  have : Nontrivial (Arm a) := nontrivial_of_right
  have : Nontrivial (Arm b) := nontrivial_of_right
  exact not_isPreconnected_compl_glue (closed_tip ha) (closed_tip hb)

/-- The bridge has a cut point precisely when both factors are connected. -/
theorem hasCutPoint_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    HasCutPoint (Space a b) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y := by
  constructor
  · exact fun h ↦ (preconnected_iff a b).mp h.toPreconnectedSpace
  · exact fun h ↦
      { toPreconnectedSpace := (preconnected_iff a b).mpr h
        exists_point := ⟨glue, midpoint_separates ha hb⟩ }

/-- Interleave countable covers of the two factors by zero-dimensional subspaces. -/
theorem wedge_countableDimensional_iff (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set Y)) :
    CountableDimensionalSpace (WedgeAt X Y a b) ↔
      CountableDimensionalSpace X ∧ CountableDimensionalSpace Y := by
  have hl := (isClosedEmbedding_inl (x₀ := a) hb).isEmbedding
  have hr := (isClosedEmbedding_inr (y₀ := b) ha).isEmbedding
  constructor
  · exact fun _ ↦ ⟨countableDimensionalSpace_of_isEmbedding hl,
      countableDimensionalSpace_of_isEmbedding hr⟩
  rintro ⟨hX, hY⟩
  obtain ⟨A, hA, hA₀⟩ := hX.out
  obtain ⟨B, hB, hB₀⟩ := hY.out
  let C (k : ℕ) : Set (WedgeAt X Y a b) :=
    if k % 2 = 0 then inl '' A (k / 2) else inr '' B (k / 2)
  refine ⟨C, eq_univ_of_forall fun z ↦ ?_, fun k ↦ ?_⟩
  · have hz : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · obtain ⟨k, hk⟩ := mem_iUnion.mp (hA.symm.subset (mem_univ x))
      refine mem_iUnion.mpr ⟨2 * k, ?_⟩
      dsimp only [C]
      rw [ite_eq_left (by omega), show 2 * k / 2 = k by omega]
      exact mem_image_of_mem _ hk
    · obtain ⟨k, hk⟩ := mem_iUnion.mp (hB.symm.subset (mem_univ y))
      refine mem_iUnion.mpr ⟨2 * k + 1, ?_⟩
      dsimp only [C]
      rw [ite_eq_right (by omega), show (2 * k + 1) / 2 = k by omega]
      exact mem_image_of_mem _ hk
  · by_cases hk : k % 2 = 0
    · have e : C k = inl '' A (k / 2) := ite_eq_left hk
      exact (Homeomorph.zeroDimensionalSpace_iff
        ((hl.homeomorphImage _).trans (Homeomorph.setCongr e.symm))).mp (hA₀ _)
    · have e : C k = inr '' B (k / 2) := ite_eq_right hk
      exact (Homeomorph.zeroDimensionalSpace_iff
        ((hr.homeomorphImage _).trans (Homeomorph.setCongr e.symm))).mp (hB₀ _)

/-- Countable dimension of the bridge is equivalent to countable dimension of both factors. -/
theorem countableDimensional_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    CountableDimensionalSpace (Space a b) ↔ CountableDimensionalSpace X ∧
      CountableDimensionalSpace Y := by
  have := unitInterval_embeddableInRealLine
  exact distribute (embeddableInRealLine_countableDimensional (X := I))
    (wedge_countableDimensional_iff ha isClosed_singleton)
    (wedge_countableDimensional_iff hb isClosed_singleton)
    (wedge_countableDimensional_iff (closed_tip ha) (closed_tip hb))

end TopologyByExample.PilotBridge
