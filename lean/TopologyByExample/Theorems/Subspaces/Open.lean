/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Principal neighbourhoods and the strong Choquet game on open subspaces

The specialisation order restricts to any subspace. In an open subspace
one can choose the generator within the image. The strong Choquet game
can be played entirely inside this same open image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

private theorem trace_principal (hf : IsEmbedding f) (y : Y) :
    f ⁻¹' saturation ({f y} : Set X) = saturation ({y} : Set Y) := by
  rw [saturation_singleton_eq, saturation_singleton_eq]
  ext z
  change SpecLE (f y) (f z) ↔ SpecLE y z
  refine ⟨fun h ↦ specLE_iff_forall_isOpen.mpr ?_, fun h ↦ h.map hf.continuous⟩
  intro U hu hy
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  exact specLE_iff_forall_isOpen.mp h V hv hy

/-- Pull back the principal open set chosen inside an open image. -/
public theorem bSpace [BSpace X] (hf : IsOpenEmbedding f) : BSpace Y := by
  constructor
  intro U hu y hy
  obtain ⟨_, ⟨z, hz, rfl⟩, ho, hm⟩ := BSpace.exists_open_saturation _
    (hf.isOpenMap _ hu) _ (mem_image_of_mem f hy)
  refine ⟨z, hz, ?_⟩
  rw [← trace_principal hf.isEmbedding z]
  exact ⟨ho.preimage hf.continuous, hm⟩

/-- Pull back a principal neighbourhood chosen inside an open image. -/
public theorem cSpace [CSpace X] (hf : IsOpenEmbedding f) : CSpace Y := by
  constructor
  intro U hu y hy
  obtain ⟨_, ⟨z, hz, rfl⟩, hm⟩ := CSpace.exists_mem_interior_saturation _
    (hf.isOpenMap _ hu) _ (mem_image_of_mem f hy)
  refine ⟨z, hz, ?_⟩
  rw [← trace_principal hf.isEmbedding z, mem_interior_iff_mem_nhds]
  exact hf.continuous.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hm)

/-- Play the marked neighbourhoods in the ambient space. A winning point lies in
the first marked neighbourhood and so has a preimage. -/
public theorem stronglyChoquet [h : StronglyChoquetSpace X] (hf : IsOpenEmbedding f) :
    StronglyChoquetSpace Y := by
  obtain ⟨V, hv, hw⟩ := h.out
  let up (p : Y × Set Y) := (f p.1, f '' p.2)
  refine ⟨fun n t p ↦ f ⁻¹' V n (up ∘ t) (up p), ?_, ?_⟩
  · intro n t p hp
    obtain ⟨hn, hs⟩ := hv n (up ∘ t) (up p) (hf.image_mem_nhds.mpr hp)
    exact ⟨hf.continuous.continuousAt.preimage_mem_nhds hn,
      (preimage_mono hs).trans (hf.injective.preimage_image _).subset⟩
  intro p hp hsub
  obtain ⟨x, hx⟩ := hw (up ∘ p) (fun n ↦ hf.image_mem_nhds.mpr (hp n))
    fun n ↦ image_subset_iff.mpr (hsub n)
  obtain ⟨y, _, rfl⟩ := hx 0
  exact ⟨y, fun n ↦ hf.injective.mem_set_image.mp (hx n)⟩

end TopologyByExample.Subspaces
