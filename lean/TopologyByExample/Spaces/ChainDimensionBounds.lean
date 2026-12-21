/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidCountableBouquet
public import TopologyByExample.Spaces.RigidPunctured
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dimension bounds for rigid extensions by finite chains

Shrinking covers on the original subspace and pulling back along the
retraction preserves the multiplicity bound. The new points form a
countable union of singletons, so countable dimension is also preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

/-- Every covering dimension bound on the base holds on the chain extension. -/
theorem coveringDimLe {d : ℕ} (h : CoveringDimLe X d) : CoveringDimLe (Space X) d := by
  intro m U ho hu
  have hc : (⋃ i, includeBase ⁻¹' U i) = univ := by
    rw [← preimage_iUnion, hu, preimage_univ]
  obtain ⟨V, hv, hs, he, hm⟩ := h m _ (fun i ↦ (ho i).preimage continuous_includeBase) hc
  refine ⟨fun i ↦ retract ⁻¹' V i, fun i ↦ (hv i).preimage continuous_retract,
    ?_, ?_, fun y ↦ hm (retract y)⟩
  · intro i y hy
    have hmem := hs i hy
    cases y with
    | base x => exact hmem
    | node n j => exact (ho i).2.2 n hmem j
  · rw [← preimage_iUnion, he, preimage_univ]

/-- The embedded base and the singletons of the chain nodes form a countable cover. -/
theorem countableDimensional (h : CountableDimensionalSpace X) :
    CountableDimensionalSpace (Space X) := by
  let U : Option (Σ n : ℕ, Fin (n + 1)) → Set (Space X)
    | none => range includeBase
    | some p => {Space.node p.1 p.2}
  refine PolishSpaces.countableDimensional_of_countable_cover U (eq_univ_of_forall ?_) ?_
  · rintro (x | ⟨n, j⟩)
    · exact mem_iUnion.mpr ⟨none, mem_range_self x⟩
    · exact mem_iUnion.mpr ⟨some ⟨n, j⟩, rfl⟩
  · rintro (_ | p)
    · exact (Homeomorph.countableDimensionalSpace_iff
        isClosedEmbedding_includeBase.isEmbedding.toHomeomorph).mp h
    · exact PolishSpaces.countableDimensional_of_subsingleton

end RigidRetraction

/-- The rigid extension of the countable bouquet has dimension at most one. -/
theorem RigidCountableBouquet.dimAtMostOne : DimAtMostOneSpace RigidCountableBouquet.Space :=
  ⟨RigidRetraction.coveringDimLe CountableBouquet.dimAtMostOneSpace.out⟩

/-- The countable bouquet is a CW complex, and the added chains preserve countable dimension. -/
theorem RigidCountableBouquet.countableDimensional :
    CountableDimensionalSpace RigidCountableBouquet.Space := by
  have := CountableBouquet.cwComplexSpace
  exact RigidRetraction.countableDimensional CWComplexes.countableDimensional

/-- The rigid extension inherits countable dimension from the integer-punctured plane. -/
theorem RigidPunctured.countableDimensional : CountableDimensionalSpace RigidPunctured.Space :=
  RigidRetraction.countableDimensional IntegerPuncturedPlane.countableDimensional

end TopologyByExample
