/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# The union of the shared and private intervals

Removing the original space leaves a dense open subspace homeomorphic to
the product of a discrete space and the closed unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SharedInterval

open Space

variable {K : Type} (D : Set K)

private abbrev Index := WithDiscreteTopology (Option D)

private def name : Index D ≃ Option D := WithTopology.equiv _ ⊥

private def strips (z : Index D × I) : Space D := strip (name D z.1) z.2

variable [TopologicalSpace K]

private theorem strips_embedding : IsOpenEmbedding (strips D) := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_prod_of_discrete_left.mpr fun i ↦ (stripEmbedding (name D i)).continuous
  · intro x y h
    exact Prod.ext ((name D).injective (strip.inj h).1) (strip.inj h).2
  · intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨⟨i, t⟩, ht, rfl⟩
    refine ⟨strip (name D i) '' (Prod.mk i ⁻¹' U), ?_, (stripEmbedding _).isOpenMap _
      (hu.preimage (continuous_const.prodMk continuous_id)), mem_image_of_mem _ ht⟩
    rintro _ ⟨u, h, rfl⟩
    exact ⟨(i, u), h, rfl⟩

omit [TopologicalSpace K] in
private theorem strips_range : range (strips D) = (range (old (D := D)))ᶜ := by
  ext z
  cases z with
  | old x => simp [strips]
  | strip i t =>
    exact iff_of_true ⟨((name D).symm i, t), by simp [strips]⟩ (by simp)

/-- The strips form a locally compact, locally connected Hausdorff space,
so Arens's theorem applies to their union. -/
theorem strip_group : CompactOpenHomeoGroup ↥((range (old (D := D)))ᶜ) := by
  rw [← strips_range]
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  exact (Homeomorph.compactOpenHomeoGroup_iff (strips_embedding D).isEmbedding.toHomeomorph).mp
    HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup

/-- The strips form a dense Baire subspace. -/
theorem baire : BaireSpace (Space D) := by
  refine baireSpace_of_isInducing_of_denseRange (strips_embedding D).isInducing ?_
  intro z
  rw [strips_range]
  cases z with
  | old x =>
    exact (common D 0 x).mem_closed isClosed_closure (subset_closure (by simp))
  | strip i t => exact subset_closure (by simp)

/-- The strip union is countable-dimensional, so adjoining it preserves
countable dimension. -/
theorem countableDimensional (h : CountableDimensionalSpace K) :
    CountableDimensionalSpace (Space D) := by
  have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace I := PolishSpaces.embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (Index D) := PolishSpaces.zeroDimensional_countableDimensional
  have hs : CountableDimensionalSpace (range (strips D)) :=
    (Homeomorph.countableDimensionalSpace_iff (strips_embedding D).isEmbedding.toHomeomorph).mp
      PolishSpaces.prod_countableDimensional
  have ho : CountableDimensionalSpace (range (old (D := D))) :=
    (Homeomorph.countableDimensionalSpace_iff (oldEmbedding D).isEmbedding.toHomeomorph).mp h
  let U : ℕ → Set (Space D) := fun n ↦ if n = 0 then range old else range (strips D)
  refine CountableDimensionalSpace.of_cover U ?_ ?_
  · intro z _
    by_cases hz : z ∈ range old
    · exact mem_iUnion.mpr ⟨0, by simpa [U] using hz⟩
    · exact mem_iUnion.mpr ⟨1, by simpa [U, strips_range] using hz⟩
  · intro n
    by_cases hn : n = 0
    · rw [show U n = range old by simp [U, hn]]
      exact ho
    · rw [show U n = range (strips D) by simp [U, hn]]
      exact hs

end TopologyByExample.SharedInterval
