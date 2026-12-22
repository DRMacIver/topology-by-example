/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Arms
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.ProjectionConeDimension
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Dimensions of two cones joined at their bases

The quotient from the cylinder to a single cone is injective away from
the tip. It increases covering dimension by at most one and preserves
countable dimension. Both conclusions then pass to the union of the
two axes in the product of the cones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.TwinCone

open PolishSpaces

private theorem unique_off_tip (x y : Disk × I) (he : q x = q y) (hx : q x ≠ tip) :
    x = y :=
  ((q_eq x y).mp he).resolve_right fun h ↦ hx (radius_zero.mp h.1)

/-- The two cones have finite covering dimension if the disk does. -/
theorem finite_of_disk (h : FiniteDimensionalSpace Disk) : FiniteDimensionalSpace Space := by
  obtain ⟨n, hn⟩ := h.out
  have hc := IndependentProjection.OrdinalCone.coveringDimLe_collapse
    continuous_q continuous_q.isClosedMap onto_q tip unique_off_tip
    (coveringDimLe_prod_of_compact hn unitInterval_dimAtMostOne.out)
  have : FiniteDimensionalSpace (Arm × Arm) := ⟨_, coveringDimLe_prod_of_compact hc hc⟩
  exact finiteDimensionalSpace_of_isClosedEmbedding closed_axes.isClosedEmbedding_subtypeVal

private theorem off_tip_embedding :
    IsOpenEmbedding (fun x : {z : Disk × I | q z ≠ tip} ↦ q x.val) := by
  have ho : IsOpen {z : Disk × I | q z ≠ tip} :=
    isClosed_singleton.isOpen_compl.preimage continuous_q
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_q.comp continuous_subtypeVal)
    (fun x y he ↦ Subtype.ext (unique_off_tip x.val y.val he x.property))
  intro U hu
  rw [← quotient_q.isOpen_preimage]
  have he : q ⁻¹' ((q ∘ Subtype.val) '' U) = Subtype.val '' U := by
    ext z
    constructor
    · rintro ⟨y, hy, he⟩
      exact ⟨y, hy, unique_off_tip y.val z he y.property⟩
    rintro ⟨y, hy, rfl⟩
    exact ⟨y, hy, rfl⟩
  rw [he]
  exact ho.isOpenMap_subtypeVal _ hu

/-- Joining two cones at their base centres preserves countable dimension. -/
theorem countable_of_disk (h : CountableDimensionalSpace Disk) :
    CountableDimensionalSpace Space := by
  have : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace I := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (Disk × I) := prod_countableDimensional
  have : CountableDimensionalSpace Arm := by
    refine (countableDimensional_iff_of_extra_point off_tip_embedding.isEmbedding tip ?_).mpr
      (countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal)
    intro y
    obtain ⟨z, rfl⟩ := onto_q y
    exact or_iff_not_imp_left.mpr fun hz ↦ ⟨⟨z, hz⟩, rfl⟩
  have : CountableDimensionalSpace (Arm × Arm) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

end TopologyByExample.TwinCone
