/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.NodecCategory
import TopologyByExample.Theorems.Subspaces.Saturation
import Mathlib.Tactic.TypeStar

/-!
# Complete Baireness from compactness and category

A compact neighbourhood basis and well-filteredness pass to closed subspaces.
In a nodec space it suffices to have the Baire property on the whole space,
since closed sets have discrete frontiers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CompletelyBaire

variable {X : Type*} [TopologicalSpace X]

/-- Every locally compact well-filtered space is completely Baire. -/
theorem of_locallyCompact_wellFiltered [LocallyCompactSpace X] [WellFilteredSpace X] :
    CompletelyBaire X := by
  intro F hf
  have := hf.locallyCompactSpace
  have : WellFilteredSpace F := Subspaces.wellFiltered IsEmbedding.subtypeVal
    hf.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  exact baireSpace_of_locallyCompact_of_wellFiltered

/-- Every Čech-complete space is completely Baire. -/
theorem of_cechComplete [h : CechCompleteSpace X] : CompletelyBaire X := by
  have := h.t35
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  exact of_weaklyLocallyCompact.of_gdelta he.isEmbedding (CechCompleteSpace.isGδ_range he)

/-- In a nodec Baire space a meagre relatively open part of a closed set
would be discrete, since it must lie in the frontier. -/
theorem of_nodec [BaireSpace X] (h : NodecSpace X) : CompletelyBaire X := by
  intro F hf
  refine baire_of_open_secondCategory fun U hu hn hm ↦ ?_
  let f : U → X := (Subtype.val : F → X) ∘ Subtype.val
  have he : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hm' : IsMeagre (range f) := by
    rw [← image_univ]
    exact he.isInducing.isMeagre_image hm
  have hs : range f ⊆ frontier F := by
    obtain ⟨V, hv, heq⟩ := isOpen_induced_iff.mp hu
    rintro _ ⟨x, rfl⟩
    refine ⟨subset_closure x.val.property, fun hx ↦ ?_⟩
    have hxv : f x ∈ V := show x.val ∈ Subtype.val ⁻¹' V from heq.symm ▸ x.property
    refine not_isMeagre_of_isOpen (hv.inter isOpen_interior) ⟨f x, hxv, hx⟩ (hm'.mono ?_)
    rintro y ⟨hy, hyf⟩
    exact ⟨⟨⟨y, interior_subset hyf⟩, heq ▸ hy⟩, rfl⟩
  have hd : IsDiscrete (range f) := (NodecSpace.iff_discrete.mp h _
    (isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hf))).mono hs
  have : DiscreteTopology U := he.toHomeomorph.discreteTopology_iff.mpr
    (isDiscrete_iff_discreteTopology.mp hd)
  exact no_isolated_of_meagre hm ⟨hn.to_subtype.some, isOpen_discrete _⟩

end TopologyByExample.CompletelyBaire
