/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BackwardSaturation
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.LocalAtTarget

/-!
# Local connectedness from dense backward orbits

For an open continuous map, connected open neighbourhoods can be
pushed forwards. It is enough to have a locally connected neighbourhood
at a point in the closure of every backward orbit. We allow the
dynamical space to be a completely invariant subspace of an ambient
space where the map is open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space covered by continuous open images of a locally connected
space is locally connected. -/
theorem locallyConnectedSpace_of_cover_openMaps [LocallyConnectedSpace Y] (g : ι → Y → X)
    (hc : ∀ i, Continuous (g i)) (ho : ∀ i, IsOpenMap (g i))
    (h : ∀ x, ∃ i y, g i y = x) : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨i, y, rfl⟩ := h x
  obtain ⟨V, hv, hvo, hy, hvc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace Y› y _
      ((hc i).continuousAt.preimage_mem_nhds hu)
  exact ⟨g i '' V, image_subset_iff.mpr hv, ho i _ hvo, mem_image_of_mem _ hy,
    hvc.image _ (hc i).continuousOn⟩

/-- Restricting an open map to the full preimage of its target
preserves openness. -/
theorem isOpenMap_restrict_of_preimage_eq {g : X → Y} {S : Set X} {T : Set Y}
    (ho : IsOpenMap g) (he : g ⁻¹' T = S) (hm : MapsTo g S T) :
    IsOpenMap (hm.restrict g S T) := by
  subst S
  exact ho.restrictPreimage T

variable {K : Set X} {f : X → X}

/-- Inside a completely invariant set, a locally connected neighbourhood
of a point approached by every backward orbit forces local connectedness
everywhere. -/
theorem locallyConnectedSpace_of_backwardSaturation
    (hf : Continuous f) (ho : IsOpenMap f) (he : f ⁻¹' K = K)
    {V : Set K} [LocallyConnectedSpace V] (hv : IsOpen V) {a : K} (ha : a ∈ V)
    (hb : ∀ y ∈ K, a.val ∈ closure (backwardSaturation f {y})) :
    LocallyConnectedSpace K := by
  have hi (n : ℕ) : f^[n] ⁻¹' K = K := by
    induction n with
    | zero => rfl
    | succ n ih => rw [iterate_succ, preimage_comp, ih, he]
  have hop (n : ℕ) : IsOpenMap f^[n] := by
    induction n with
    | zero => exact IsOpenMap.id
    | succ n ih => exact ih.comp ho
  have hm (n : ℕ) : MapsTo f^[n] K K := mapsTo_iff_subset_preimage.mpr (hi n).ge
  let g (n : ℕ) := (hm n).restrict _ _ _
  refine locallyConnectedSpace_of_cover_openMaps (fun n ↦ V.domRestrict (g n)) (fun n ↦ ?_)
    (fun n ↦ (isOpenMap_restrict_of_preimage_eq (hop n) (hi n) (hm n)).domRestrict hv)
    fun y ↦ ?_
  · exact ((hf.iterate n).continuousOn.mapsToRestrict (hm n)).comp continuous_subtypeVal
  · obtain ⟨U, hu, heq⟩ := isOpen_induced_iff.mp hv
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp (hb y y.property) U hu
      (show a ∈ Subtype.val ⁻¹' U by rwa [heq])
    obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hx'
    have he' : f^[n] x = y.val := hn
    have hxK : x ∈ K := (hi n).le (show f^[n] x ∈ K by rw [he']; exact y.property)
    have hxV : (⟨x, hxK⟩ : K) ∈ V := by rw [← heq]; exact hx
    exact ⟨n, ⟨⟨x, hxK⟩, hxV⟩, Subtype.ext he'⟩

/-- Any locally connected subspace containing an interior point of the
given kind must force local connectedness of the dynamical space. -/
theorem locallyConnectedSpace_of_interior_of_backwardSaturation
    (hf : Continuous f) (ho : IsOpenMap f) (he : f ⁻¹' K = K)
    {A : Set K} [LocallyConnectedSpace A] {a : K} (ha : a ∈ interior A)
    (hb : ∀ y ∈ K, a.val ∈ closure (backwardSaturation f {y})) :
    LocallyConnectedSpace K := by
  have : LocallyConnectedSpace (interior A) :=
    (IsOpenEmbedding.inclusion (interior_subset (s := A))
      (isOpen_interior.preimage continuous_subtypeVal)).locallyConnectedSpace
  exact locallyConnectedSpace_of_backwardSaturation hf ho he isOpen_interior ha hb

end TopologyByExample
