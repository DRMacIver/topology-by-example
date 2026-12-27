/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Constructions

/-!
# Connected neighbourhood bases and the largest locally connected open set

We distinguish having connected neighbourhoods in every
neighbourhood of one point from having a locally connected
open neighbourhood. The latter holds throughout the interior
of the set of points with the former property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

/-- Every neighbourhood contains a connected neighbourhood of this point.
These smaller neighbourhoods are not required to be open. -/
def HasConnectedBasisAt {X : Type*} [TopologicalSpace X] (x : X) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, IsPreconnected V ∧ V ⊆ U

/-- The largest open subspace that is locally connected. -/
def openLocallyConnectedLocus (X : Type*) [TopologicalSpace X] : Set X :=
  interior {x | HasConnectedBasisAt x}

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  {x : X} {y : Y} {U : Set X}

/-- Local connectivity is equivalent to having such a basis everywhere. -/
theorem locallyConnectedSpace_iff_hasConnectedBasisAt :
    LocallyConnectedSpace X ↔ ∀ x : X, HasConnectedBasisAt x :=
  locallyConnectedSpace_iff_connected_subsets

/-- Open continuous maps transport connected neighbourhood bases. -/
theorem HasConnectedBasisAt.map (h : HasConnectedBasisAt x) (ho : IsOpenMap f)
    (hc : Continuous f) : HasConnectedBasisAt (f x) := by
  intro U hu
  obtain ⟨V, hv, hp, hs⟩ := h _ (hc.continuousAt.preimage_mem_nhds hu)
  exact ⟨_, ho.image_mem_nhds hv, hp.image f hc.continuousOn, image_subset_iff.mpr hs⟩

/-- Test the basis condition in any open chart. -/
theorem hasConnectedBasisAt_iff_of_isOpenEmbedding (hf : IsOpenEmbedding f) :
    HasConnectedBasisAt (f x) ↔ HasConnectedBasisAt x := by
  refine ⟨fun h U hu ↦ ?_, fun h ↦ h.map hf.isOpenMap hf.continuous⟩
  obtain ⟨V, hv, hp, hs⟩ := h _ (hf.image_mem_nhds.mpr hu)
  refine ⟨f ⁻¹' V, hf.continuous.continuousAt.preimage_mem_nhds hv, ?_,
    (preimage_mono hs).trans (preimage_image_eq _ hf.injective).subset⟩
  rw [← hf.isEmbedding.isInducing.isPreconnected_image,
    image_preimage_eq_of_subset (hs.trans (image_subset_range ..))]
  exact hp

/-- The basis condition holds at a pair exactly when it holds
in each factor. -/
theorem hasConnectedBasisAt_prod_iff :
    HasConnectedBasisAt (x, y) ↔ HasConnectedBasisAt x ∧ HasConnectedBasisAt y := by
  refine ⟨fun h ↦ ⟨h.map isOpenMap_fst continuous_fst, h.map isOpenMap_snd continuous_snd⟩,
    fun h W hw ↦ ?_⟩
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp hw
  obtain ⟨U, hu, hp, ht⟩ := h.1 _ ha
  obtain ⟨V, hv, hq, hw⟩ := h.2 _ hb
  exact ⟨_, prod_mem_nhds hu hv, hp.prod hq, (prod_mono ht hw).trans hs⟩

/-- A non-isolated point in a totally disconnected space has
no connected neighbourhood. -/
theorem not_hasConnectedBasisAt_of_totallyDisconnectedSpace [TotallyDisconnectedSpace X]
    (hx : (𝓝[≠] x).NeBot) : ¬HasConnectedBasisAt x := by
  intro h
  obtain ⟨V, hv, hp, -⟩ := h univ univ_mem
  obtain ⟨z, hz, hn⟩ := hx.nonempty_of_mem
    (inter_mem (mem_nhdsWithin_of_mem_nhds hv) self_mem_nhdsWithin)
  exact hn (hp.subsingleton hz (mem_of_mem_nhds hv))

/-- Openness of the locally connected locus. -/
theorem isOpen_openLocallyConnectedLocus (X : Type*) [TopologicalSpace X] :
    IsOpen (openLocallyConnectedLocus X) := isOpen_interior

/-- An open subspace is locally connected exactly when it lies
inside the locus. -/
theorem locallyConnectedSpace_iff_subset_openLocallyConnectedLocus (hu : IsOpen U) :
    LocallyConnectedSpace U ↔ U ⊆ openLocallyConnectedLocus X := by
  rw [locallyConnectedSpace_iff_hasConnectedBasisAt]
  constructor
  · intro h
    exact interior_maximal (fun x hx ↦
      (hasConnectedBasisAt_iff_of_isOpenEmbedding hu.isOpenEmbedding_subtypeVal).mpr
        (h ⟨x, hx⟩)) hu
  · intro h x
    exact (hasConnectedBasisAt_iff_of_isOpenEmbedding hu.isOpenEmbedding_subtypeVal).mp
      (interior_subset (h x.property))

/-- The largest open locally connected subspace is itself locally connected. -/
theorem locallyConnectedSpace_openLocallyConnectedLocus (X : Type*) [TopologicalSpace X] :
    LocallyConnectedSpace (openLocallyConnectedLocus X) :=
  (locallyConnectedSpace_iff_subset_openLocallyConnectedLocus
    (isOpen_openLocallyConnectedLocus X)).mpr Subset.rfl

end TopologyByExample
