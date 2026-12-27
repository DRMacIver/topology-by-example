/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Constructions

/-!
# Isolating one point of a finite fibre

An open and closed map with finite fibres can be restricted over
arbitrarily small target sets near a given value. On the chosen
part of the source the restricted map is open, closed and onto,
and just one point of the original fibre remains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Filter Set Topology

namespace TopologyByExample

variable {X Y : Type*}
  {f : X → Y} {K : Set X} {W : Set Y}

/-- Relative images in a restricted map can be computed in the ambient space. -/
theorem image_subtype_map_inter_preimage (h : MapsTo f (K ∩ f ⁻¹' W) W) (C : Set X) :
    Subtype.map f h '' (Subtype.val ⁻¹' C) = Subtype.val ⁻¹' (f '' (K ∩ C)) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, ⟨x.property.1, hx⟩, rfl⟩
  · rintro ⟨x, hx, he⟩
    exact ⟨⟨x, hx.1, show f x ∈ W from he.symm ▸ y.property⟩, hx.2, Subtype.ext he⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Restricting over a target set and intersecting the source with
a closed set preserves closedness of the map. -/
theorem isClosedMap_subtype_inter_preimage (hc : IsClosedMap f) (hk : IsClosed K)
    (h : MapsTo f (K ∩ f ⁻¹' W) W) : IsClosedMap (Subtype.map f h) := by
  intro S hs
  obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.mp hs
  rw [image_subtype_map_inter_preimage]
  exact (hc _ (hk.inter hC)).preimage continuous_subtypeVal

/-- The corresponding restriction preserves openness for an open set
in the source. -/
theorem isOpenMap_subtype_inter_preimage (ho : IsOpenMap f) (hk : IsOpen K)
    (h : MapsTo f (K ∩ f ⁻¹' W) W) : IsOpenMap (Subtype.map f h) := by
  intro S hs
  obtain ⟨C, hC, rfl⟩ := isOpen_induced_iff.mp hs
  rw [image_subtype_map_inter_preimage]
  exact (ho _ (hk.inter hC)).preimage continuous_subtypeVal

/-- If an open closed map has a singleton fibre and a preconnected
target, the source is preconnected. -/
theorem preconnectedSpace_of_isOpenMap_of_isClosedMap [PreconnectedSpace Y]
    (ho : IsOpenMap f) (hc : IsClosedMap f)
    (x : X) (hx : ∀ z, f z = f x → z = x) : PreconnectedSpace X := by
  have h (S : Set X) (hs : IsClopen S) (hn : S.Nonempty) : x ∈ S := by
    have he : IsClopen (f '' S) := ⟨hc _ hs.1, ho _ hs.2⟩
    obtain ⟨z, hz, he⟩ := (show f x ∈ f '' S by rw [he.eq_univ (hn.image f)]; exact mem_univ _)
    exact hx z he ▸ hz
  apply preconnectedSpace_iff_clopen.mpr
  intro S hs
  by_cases hn : S.Nonempty
  · right
    apply eq_univ_of_forall
    intro y
    by_contra hy
    exact h Sᶜ hs.compl ⟨y, hy⟩ (h S hs hn)
  · exact Or.inl (not_nonempty_iff_eq_empty.mp hn)

variable [T3Space X] {x : X} {U : Set X}

/-- Restrict to a neighbourhood separating a chosen point from the
rest of its fibre. Every smaller target set admits the same restriction,
whether or not it contains the distinguished value. -/
theorem exists_open_closed_patch (hf : Continuous f) (ho : IsOpenMap f) (hc : IsClosedMap f)
    (hfin : (f ⁻¹' {f x}).Finite) (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 (f x), ∀ W ⊆ V, ∃ A : Set X, ∃ h : MapsTo f A W,
      A ⊆ U ∧ (W ∈ 𝓝 (f x) → A ∈ 𝓝 x) ∧ (∀ z ∈ A, f z = f x → z = x) ∧
      IsOpenMap (Subtype.map f h) ∧ IsClosedMap (Subtype.map f h) ∧
        Surjective (Subtype.map f h) := by
  have hx : (f ⁻¹' {f x} \ {x})ᶜ ∈ 𝓝 x :=
    (show (f ⁻¹' {f x} \ {x}).Finite from hfin.sdiff).isClosed.isOpen_compl.mem_nhds (by simp)
  obtain ⟨K, hK, hk, hsub⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu hx)
  have ha := mem_interior_iff_mem_nhds.mpr hK
  have hi (z) (hz : z ∈ K) (he : f z = f x) : z = x := by
    by_contra hne
    exact (hsub hz).2 ⟨he, hne⟩
  have hm : f x ∉ f '' (K \ interior K) := by
    rintro ⟨z, ⟨hz, hz'⟩, he⟩
    exact hz' ((hi z hz he).symm ▸ ha)
  refine ⟨f '' interior K ∩ (f '' (K \ interior K))ᶜ, inter_mem
    ((ho _ isOpen_interior).mem_nhds (mem_image_of_mem f ha))
    ((hc _ (hk.sdiff isOpen_interior)).isOpen_compl.mem_nhds hm), ?_⟩
  intro W hw
  have he : K ∩ f ⁻¹' W = interior K ∩ f ⁻¹' W := by
    apply Subset.antisymm _ (inter_subset_inter interior_subset Subset.rfl)
    intro z hz
    exact ⟨by by_contra hn; exact (hw hz.2).2 ⟨z, ⟨hz.1, hn⟩, rfl⟩, hz.2⟩
  have h : MapsTo f (K ∩ f ⁻¹' W) W := fun _ hz ↦ hz.2
  refine ⟨_, h, fun _ hz ↦ (hsub hz.1).1,
    fun hW ↦ inter_mem hK (hf.continuousAt.preimage_mem_nhds hW), fun z hz ↦ hi z hz.1,
    ?_, isClosedMap_subtype_inter_preimage hc hk h, ?_⟩
  · revert h
    rw [he]
    intro h
    exact isOpenMap_subtype_inter_preimage ho isOpen_interior _
  · intro y
    obtain ⟨z, hz, he⟩ := (hw y.property).1
    exact ⟨⟨z, interior_subset hz, show f z ∈ W from he.symm ▸ y.property⟩, Subtype.ext he⟩

end TopologyByExample
