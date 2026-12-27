/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Matching
import TopologyByExample.Theorems.SparseTwin017
import TopologyByExample.Theorems.TinyBundle020
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Monotone images of dendrites

A closed surjection with connected fibres pulls back connected sets to
connected sets. A Hausdorff monotone image of a dendrite is therefore a
dendrite, and such a map carries each arc onto the arc between the images
of its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

namespace MonotoneOnto

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → Y} {g : Y → Z} {a b c p : X}

/-- Continuity of a monotone surjection. -/
theorem continuous (h : MonotoneOnto f) : Continuous f := h.1

/-- Surjectivity in the definition of monotone mapping. -/
theorem surjective (h : MonotoneOnto f) : Surjective f := h.2.1

/-- Homeomorphisms are monotone. -/
theorem of_homeomorph (f : X ≃ₜ Y) : MonotoneOnto f :=
  ⟨f.continuous, f.surjective, fun y ↦ by
    rw [show f ⁻¹' {y} = {f.symm y} by ext; exact f.toEquiv.eq_symm_apply.symm]
    exact isConnected_singleton⟩

section Compact

variable [CompactSpace X] [T2Space Y]

/-- Preconnected sets pull back to preconnected sets. -/
theorem preimage (h : MonotoneOnto f) {S : Set Y} (hs : IsPreconnected S) :
    IsPreconnected (f ⁻¹' S) :=
  isPreconnected_preimage_of_connectedFibers h.continuous.isClosedMap
    (fun y ↦ (h.2.2 y).isPreconnected) hs (by rw [h.surjective.range_eq]; exact subset_univ _)

/-- Composition of monotone surjections with compact source and Hausdorff
intermediate space. -/
theorem comp (hg : MonotoneOnto g) (hf : MonotoneOnto f) : MonotoneOnto (g ∘ f) := by
  refine ⟨hg.1.comp hf.1, hg.surjective.comp hf.surjective, fun z ↦
    ⟨?_, hf.preimage (hg.2.2 z).isPreconnected⟩⟩
  obtain ⟨x, hx⟩ := hg.surjective.comp hf.surjective z
  exact ⟨x, hx⟩

/-- Hereditary unicoherence descends through a monotone surjection. -/
theorem huc (h : MonotoneOnto f) (hX : HereditarilyUnicoherentSpace X) :
    HereditarilyUnicoherentSpace Y := by
  intro A B ha hA hb hB
  have hc := hX (f ⁻¹' A) (f ⁻¹' B) (ha.isClosed.preimage h.1).isCompact (h.preimage hA)
    (hb.isClosed.preimage h.1).isCompact (h.preimage hB)
  have hh := hc.image f h.1.continuousOn
  rwa [← preimage_inter, image_preimage_eq _ h.surjective] at hh

end Compact

/-- Hausdorff monotone images of dendrites are dendrites. -/
theorem dendrite [T2Space Y] (h : MonotoneOnto f) (hX : DendriteSpace X) :
    DendriteSpace Y := by
  obtain ⟨hc, hm, hp, hl, hn⟩ := hX
  let _ := metrizableSpaceMetric X
  have : CompactSpace Y := h.surjective.compactSpace h.1
  have : SecondCountableTopology Y := secondCountable_of_compact_surjection h.1 h.surjective
  exact ⟨inferInstance, metrizableSpace_of_t3_secondCountable _,
    h.surjective.connectedSpace h.1, locallyConnectedSpace_of_compact_surjective h.1 h.surjective,
    (h.huc hn.hereditarilyUnicoherentSpace).noSimpleClosedCurve⟩

variable [DendriteC2.Tree X] [DendriteC2.Tree Y]

/-- Betweenness is preserved by monotone surjections. -/
theorem between (h : MonotoneOnto f) (hp : p ∈ arcHull a b) : f p ∈ arcHull (f a) (f b) :=
  arcHull_subset (h.preimage (arc_connected _ _).isPreconnected)
    (left_mem_arcHull (f a) (f b)) (right_mem_arcHull (f a) (f b)) hp

/-- The image of an arc is the whole arc of the images, possibly a point. -/
theorem image_arc (h : MonotoneOnto f) (a b : X) :
    f '' arcHull a b = arcHull (f a) (f b) :=
  Subset.antisymm (image_subset_iff.mpr fun _ hp ↦ h.between hp)
    (arcHull_subset ((arc_connected a b).isPreconnected.image f h.1.continuousOn)
      (mem_image_of_mem _ (left_mem_arcHull _ _)) (mem_image_of_mem _ (right_mem_arcHull _ _)))

/-- A monotone surjection preserves medians. -/
theorem map_median (h : MonotoneOnto f) (a b c : X) :
    f (median a b c) = median (f a) (f b) (f c) := by
  obtain ⟨ha, hb, hc⟩ := median_mem a b c
  exact eq_median (h.between ha) (h.between hb) (h.between hc)

/-- Points in one direction at the image puncture have preimages in one
direction at the original puncture. -/
theorem of_side (h : MonotoneOnto f) (hs : f b ∈ side (f p) (f a)) : b ∈ side p a :=
  side_iff.mpr fun hp ↦ side_iff.mp hs (h.between hp)

end MonotoneOnto

end TopologyByExample.MonotoneDendrites
