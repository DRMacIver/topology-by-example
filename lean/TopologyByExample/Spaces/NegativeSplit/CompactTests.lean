/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceTags
public import TopologyByExample.Spaces.RealsCocountablePoint
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# Compact tests for an upper chain over incidence tags

The original space is open in the tagged space, which is closed in the
extension by the upper chain. Compact generation descends along both
embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TaggedCocountable

section Pullback

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {j : X → Y}

private theorem restrict_test (hj : IsEmbedding j) (A : Set X) {K : Type} [TopologicalSpace K]
    {f : K → Y} (hf : Continuous f) :
    ∃ g : ↥(f ⁻¹' range j) → X, Continuous g ∧ f ⁻¹' (j '' A) = Subtype.val '' (g ⁻¹' A) := by
  choose g hg using fun z : ↥(f ⁻¹' range j) ↦ (show ∃ x, j x = f z.val from z.property)
  have he : j ∘ g = f ∘ Subtype.val := funext hg
  refine ⟨g, hj.continuous_iff.mpr (he.symm ▸ hf.comp continuous_subtypeVal), ?_⟩
  ext t
  constructor
  · rintro ⟨x, hx, heq⟩
    let z : ↥(f ⁻¹' range j) := ⟨t, x, heq⟩
    have h : g z = x := hj.injective ((hg z).trans heq.symm)
    exact ⟨z, (show g z ∈ A from h.symm ▸ hx), rfl⟩
  · rintro ⟨z, hz, rfl⟩
    exact ⟨g z, hz, hg z⟩

variable [CompactlyGeneratedSpace Y]

private theorem generated_closed (hj : IsClosedEmbedding j) : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isClosed
  intro A ha
  apply hj.isClosed_iff_image_isClosed.mpr
  apply CompactlyGeneratedSpace.isClosed'
  intro K _ _ _ f hf
  have hd := hj.isClosed_range.preimage hf
  have : CompactSpace ↥(f ⁻¹' range j) := isCompact_iff_compactSpace.mp hd.isCompact
  obtain ⟨g, hg, he⟩ := restrict_test hj.isEmbedding A hf
  rw [he]
  exact hd.isClosedMap_subtypeVal _ (ha _ g hg)

private theorem generated_open (hj : IsOpenEmbedding j) : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro A ha
  apply hj.isOpen_iff_image_isOpen.mpr
  apply CompactlyGeneratedSpace.isOpen'
  intro K _ _ _ f hf
  have hd := hj.isOpen_range.preimage hf
  have : LocallyCompactSpace ↥(f ⁻¹' range j) := hd.locallyCompactSpace
  obtain ⟨g, hg, he⟩ := restrict_test hj.isEmbedding A hf
  rw [he]
  apply hd.isOpenMap_subtypeVal
  exact CompactlyGeneratedSpace.isOpen' fun L _ _ _ u hu ↦ ha L (g ∘ u) (hg.comp hu)

end Pullback

/-- Compact generation descends through the lower and original inclusions. -/
theorem reflects_generated {K : Type} [TopologicalSpace K] (o : LinearOrder K)
    (h : CompactlyGeneratedSpace (UpperChain.Point (IncidenceTags.Point K o))) :
    CompactlyGeneratedSpace K := by
  have : CompactlyGeneratedSpace (IncidenceTags.Point K o) :=
    generated_closed UpperChain.lowerEmbedding
  exact generated_open (IncidenceTags.oldEmbedding (o := o))

open RealsCocountablePoint

/-- A compactly generated extension would make the original line with
its extra point both compactly generated and weak Hausdorff. -/
theorem not_generated (o : LinearOrder RealsCocountablePoint) :
    ¬ CompactlyGeneratedSpace (UpperChain.Point (IncidenceTags.Point RealsCocountablePoint o)) := by
  intro h
  have := reflects_generated o h
  have := CompactTests.reals_k2h
  exact not_weakHausdorff (CompactTests.two_k2h_cgwh (X := RealsCocountablePoint)).2

/-- The extra point adds only a singleton to a zero-dimensional cover. -/
theorem dimension : CountableDimensionalSpace RealsCocountablePoint := by
  have : GeneralizedOrderedSpace ℝ := generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  obtain ⟨F, hf, hz⟩ := (GeneralizedOrderedSpace.countableDimensional (X := ℝ)).out
  apply PolishSpaces.countableDimensionalSpace_of_union {infty} (fun n ↦ ofReal '' F n) _
    (by infer_instance) (fun n ↦ PolishSpaces.zeroDimensionalSpace_image
      isOpenEmbedding_ofReal.isInducing (hz n))
  refine eq_univ_of_forall fun p ↦ ?_
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · exact Or.inl rfl
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, F n by rw [hf]; trivial)
  exact Or.inr (mem_iUnion.mpr ⟨n, x, hn, rfl⟩)

end TopologyByExample.TaggedCocountable
