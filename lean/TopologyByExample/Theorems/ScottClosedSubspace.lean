/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.TypeStar

/-!
# Closed subspaces of Scott dcpos

The supremum of a nonempty directed set in a closed subspace of a d-space
remains in the subspace. If the ambient topology is Scott, a Scott-open
set in the subspace extends to a Scott-open set by adjoining the complement
of the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ScottClosed

variable {X : Type*} [TopologicalSpace X] {A : Set X}

private theorem reflect {x y : A} (h : SpecLE x.val y.val) : SpecLE x y :=
  specLE_iff_specializes.mpr
    (IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp h))

variable [DSpace X]

private theorem lub_mem_closure {D : Set X} (hne : D.Nonempty)
    (hd : DirectedOn SpecLE D) {s : X} (hs : IsSpecLUB D s) : s ∈ closure D := by
  have : T0Space X := DSpace.t0
  obtain ⟨p, hp, hpc⟩ := DSpace.exists_lub_and_mem_closure D hne hd
  rw [hs.eq hp]
  exact hpc

/-- A closed subspace of a d-space is a d-space. -/
theorem dSpace (ha : IsClosed A) : DSpace A where
  t0 := by
    have : T0Space X := DSpace.t0
    infer_instance
  exists_lub_and_mem_closure D hne hd := by
    have hv : DirectedOn SpecLE (Subtype.val '' D) := by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
      exact ⟨z.val, mem_image_of_mem _ hz, hxz.map continuous_subtypeVal,
        hyz.map continuous_subtypeVal⟩
    obtain ⟨s, hs, hsc⟩ := DSpace.exists_lub_and_mem_closure _ (hne.image _) hv
    have hsa : s ∈ A := closure_minimal (image_subset_iff.mpr fun d _ ↦ d.property) ha hsc
    refine ⟨⟨s, hsa⟩, ⟨fun d hd ↦ reflect (hs.1 _ (mem_image_of_mem _ hd)), ?_⟩,
      closure_subtype.mpr hsc⟩
    intro u hu
    refine reflect (hs.2 u.val ?_)
    rintro _ ⟨d, hd, rfl⟩
    exact (hu d hd).map continuous_subtypeVal

/-- A closed subspace of a d-space with the Scott topology has the Scott
topology of its own specialisation order. -/
theorem scottTopologySpace [ScottTopologySpace X] (ha : IsClosed A) :
    ScottTopologySpace A where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · have : DSpace A := dSpace ha
      intro hu
      refine ⟨IsOpen.isSaturated hu, fun D hne hd s hs hsu ↦ ?_⟩
      obtain ⟨d, hdu, hdd⟩ := mem_closure_iff.mp (lub_mem_closure hne hd hs) U hu hsu
      exact ⟨d, hdd, hdu⟩
    intro hu
    let V := {x : X | ∀ hx : x ∈ A, (⟨x, hx⟩ : A) ∈ U}
    have he : U = (Subtype.val : A → X) ⁻¹' V := by
      ext x
      exact ⟨fun h _ ↦ h, fun h ↦ h x.property⟩
    rw [he]
    refine IsOpen.preimage continuous_subtypeVal
      ((ScottTopologySpace.isOpen_iff_isScottOpenSpec V).mpr ?_)
    refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
    · intro x hx y hxy hy
      have hxa : x ∈ A := closure_minimal (singleton_subset_iff.mpr hy) ha hxy
      exact isSaturated_iff_forall_specLE.mp hu.1 _ (hx hxa) _ (reflect hxy)
    intro D hne hd s hs hsv
    by_contra hmiss
    have hsub : D ⊆ A := by
      intro d hdd
      by_contra hda
      exact hmiss ⟨d, hdd, fun h ↦ (hda h).elim⟩
    have hsa := closure_minimal hsub ha (lub_mem_closure hne hd hs)
    let E := (Subtype.val : A → X) ⁻¹' D
    have hen : E.Nonempty := by
      obtain ⟨d, hdd⟩ := hne
      exact ⟨⟨d, hsub hdd⟩, hdd⟩
    have hed : DirectedOn SpecLE E := by
      intro x hx y hy
      obtain ⟨z, hz, hxz, hyz⟩ := hd _ hx _ hy
      exact ⟨⟨z, hsub hz⟩, hz, reflect hxz, reflect hyz⟩
    have hes : IsSpecLUB E ⟨s, hsa⟩ := by
      refine ⟨fun d hdd ↦ reflect (hs.1 _ hdd), fun u hub ↦ reflect (hs.2 u.val ?_)⟩
      exact fun d hdd ↦ (hub ⟨d, hsub hdd⟩ hdd).map continuous_subtypeVal
    obtain ⟨d, hdd, hdu⟩ := hu.2 E hen hed _ hes (hsv hsa)
    exact hmiss ⟨d.val, hdd, fun _ ↦ hdu⟩

end TopologyByExample.ScottClosed
