/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TaggedLayer.Arcs
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.LocalAtTarget
import Mathlib.Tactic.TypeStar

/-!
# Local injective paths in a space with an open tagged layer

Near an ordinary point we may shrink to a path connected open set in
the original space and keep all tags above it. The corresponding part
of the tagged layer is open in that layer, so it is still perfect and
locally path connected. Near a tagged point the open layer alone suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.TaggedLayer

private theorem perfect_of_open_embedding {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [PerfectSpace B] {f : A → B} (hf : IsOpenEmbedding f) : PerfectSpace A := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro x
  by_contra hx
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at hx
  have h := hf.isOpenMap _ hx
  rw [image_singleton, isOpen_singleton_iff_punctured_nhds] at h
  exact (PerfectSpace.not_isolated (f x)).ne h

variable {J : Type*} [TopologicalSpace J] (D : Set J)

private theorem specializes_ordinary (x : Space D) : x ⤳ ordinary D (proj x) := by
  rcases ordinary_or_tagged D x with ⟨y, rfl⟩ | ⟨y, rfl⟩
  · exact specializes_rfl
  · exact tagged_specializes D y

variable [T2Space J] [LocallyPathConnectedSpace J] [LocallyPathConnectedSpace D] [PerfectSpace D]

private theorem at_ordinary (x : J) (O : Set (Space D)) (ho : IsOpen O) (hx : ordinary D x ∈ O) :
    ∃ U : Set (Space D), IsOpen U ∧ ordinary D x ∈ U ∧ U ⊆ O ∧
      InjectivelyPathConnectedSpace U := by
  obtain ⟨V, ⟨hv, hxv, hp⟩, hs⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp
    ((ho.preimage (continuous_ordinary D)).mem_nhds hx)
  let E := (Subtype.val : V → J) ⁻¹' D
  have he := D.restrictPreimage_isOpenEmbedding hv.isOpenEmbedding_subtypeVal
  have : LocallyPathConnectedSpace E := he.locallyPathConnectedSpace
  have : PerfectSpace E := perfect_of_open_embedding he
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hp
  let W : Set (J × Prop) := {z | z.2 → z.1 ∈ D}
  let k : Space E → Space D := W.restrictPreimage (Prod.map (Subtype.val : V → J) id)
  have hk : IsOpenEmbedding k := W.restrictPreimage_isOpenEmbedding
    (hv.isOpenEmbedding_subtypeVal.prodMap .id)
  refine ⟨range k, hk.isOpen_range, ⟨ordinary E ⟨x, hxv⟩, rfl⟩, ?_,
    (Homeomorph.injectivelyPathConnectedSpace_iff hk.isEmbedding.toHomeomorph).mp
      (injectivelyPathConnectedSpace E)⟩
  rintro _ ⟨y, rfl⟩
  have hm : ordinary D (proj (k y)) ∈ O := hs y.val.1.property
  exact (specializes_ordinary D (k y)).mem_open ho hm

/-- A locally path connected Hausdorff space with an open tagged copy of
a perfect locally path connected subspace is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace (Space D) := by
  refine ⟨fun x O ho hx ↦ ?_⟩
  rcases ordinary_or_tagged D x with ⟨x, rfl⟩ | ⟨x, rfl⟩
  · exact at_ordinary D x O ho hx
  have he := isOpenEmbedding_tagged D
  have : LocallyInjectivelyPathConnectedSpace D :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  obtain ⟨V, hv, hxv, hs, hp⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x _
    (ho.preimage he.continuous) hx
  exact ⟨tagged D '' V, he.isOpenMap _ hv, mem_image_of_mem _ hxv, image_subset_iff.mpr hs,
    (Homeomorph.injectivelyPathConnectedSpace_iff (he.isEmbedding.homeomorphImage V)).mp hp⟩

end TopologyByExample.TaggedLayer
