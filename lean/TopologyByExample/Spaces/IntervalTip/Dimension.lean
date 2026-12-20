/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Base
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.DimensionPairs

/-!
# Dimension of the ray with an extra interval

Both pieces admit countable covers by zero-dimensional subspaces. For covering
dimension the ray alone suffices, since pulling back a shrinking on the ray
respects every open set of the larger space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IntervalTip

open Space

private theorem orderedRay : GeneralizedOrderedSpace (OnePoint LongRay) :=
  generalizedOrdered_of_orderable ClosedLongRay.linearlyOrderable

/-- The projection lifts any finite open cover shrinking of multiplicity at most two. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace Space := by
  have : GeneralizedOrderedSpace (OnePoint LongRay) := orderedRay
  constructor
  intro m U hu hc
  obtain ⟨V, hv, hs, hcover, horder⟩ := GeneralizedOrderedSpace.dimAtMostOne.out m
    (fun i ↦ base ⁻¹' U i) (fun i ↦ (hu i).preimage continuous_base)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun i ↦ proj ⁻¹' V i, fun i ↦ (hv i).preimage continuous_proj,
    fun i x hx ↦ (specializes_proj x).mem_open (hu i) (hs i hx), ?_, fun x ↦ horder (proj x)⟩
  rw [← preimage_iUnion, hcover, preimage_univ]

/-- The ray and interval are countable-dimensional as ordered spaces. -/
theorem countableDimensionalSpace : CountableDimensionalSpace Space := by
  let A : ℕ → Set Space := fun n ↦ if n = 0 then range base else range tip
  apply CountableDimensionalSpace.of_cover A
  · rintro (x | t) _
    · exact mem_iUnion.mpr ⟨0, mem_range_self x⟩
    · exact mem_iUnion.mpr ⟨1, mem_range_self t⟩
  rintro (_ | n)
  · have : GeneralizedOrderedSpace (OnePoint LongRay) := orderedRay
    exact (Homeomorph.countableDimensionalSpace_iff closed_base.isEmbedding.toHomeomorph).mp
      GeneralizedOrderedSpace.countableDimensional
  · have : GeneralizedOrderedSpace unitInterval :=
      generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
    exact (Homeomorph.countableDimensionalSpace_iff open_tip.isEmbedding.toHomeomorph).mp
      GeneralizedOrderedSpace.countableDimensional

end TopologyByExample.IntervalTip
