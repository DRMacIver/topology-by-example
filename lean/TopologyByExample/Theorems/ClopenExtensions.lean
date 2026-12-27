/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Maps.Basic

/-!
# Disjoint open extensions and components

Clopen subsets of an open subspace extend to ambient open sets.
Density ensures that disjoint extensions stay disjoint. Connectedness
of the subspace forces each open component meeting the subspace to
reach beyond every closed set in the original open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {U : Set X} {A B : Set U} {V W : Set Y}

/-- Extend the open part of a relative clopen partition to an open set
in any space inducing the given topology. -/
theorem exists_open_extension (hf : IsInducing f) (hu : IsOpen U) (ha : IsOpen A) :
    ∃ V, IsOpen V ∧ f ⁻¹' V = Subtype.val '' A :=
  hf.isOpen_iff.mp (hu.isOpenMap_subtypeVal A ha)

omit [TopologicalSpace X] in
/-- Disjointness of any two open extensions follows from density. -/
theorem disjoint_of_open_extensions (hd : DenseRange f)
    (hv : IsOpen V) (hw : IsOpen W)
    (ha : f ⁻¹' V = Subtype.val '' A) (hb : f ⁻¹' W = Subtype.val '' B)
    (hab : Disjoint A B) : Disjoint V W := by
  apply disjoint_left.mpr
  intro y hy hz
  obtain ⟨x, hx, hx'⟩ := hd.exists_mem_open (hv.inter hw) ⟨y, hy, hz⟩
  have hx₁ : x ∈ Subtype.val '' A := ha ▸ (show x ∈ f ⁻¹' V from hx)
  have hx₂ : x ∈ Subtype.val '' B := hb ▸ (show x ∈ f ⁻¹' W from hx')
  obtain ⟨a, hA, rfl⟩ := hx₁
  obtain ⟨b, hB, he⟩ := hx₂
  exact disjoint_left.mp hab hA (Subtype.val_injective he ▸ hB)

/-- Let a relatively closed set in a proper open part of a connected
space be extended to an open set in a locally connected space. Every
component of the extension that meets the image must also meet the
image outside any closed subset of the original open part. -/
theorem exists_mem_component_outside_of_open_extension
    [PreconnectedSpace X] [LocallyConnectedSpace Y]
    (hf : Continuous f) (hu : U ≠ univ) (ha : IsClosed A)
    (hv : IsOpen V) (he : f ⁻¹' V = Subtype.val '' A)
    {D : Set X} (hd : IsClosed D) (hdu : D ⊆ U)
    {x : X} (hx : f x ∈ V) :
    ∃ y, f y ∈ connectedComponentIn V (f x) ∧ y ∉ D := by
  let C := connectedComponentIn V (f x)
  by_contra! hn
  have hs : f ⁻¹' C ⊆ D := fun _ hy ↦ hn _ hy
  obtain ⟨T, ht, heT⟩ := isClosed_induced_iff.mp ha
  obtain ⟨P, hp, heP⟩ := isClosed_induced_iff.mp
    (isClosed_connectedComponent (α := V) (x := ⟨f x, hx⟩))
  have he' : f ⁻¹' V = U ∩ T := by rw [he, ← heT, Subtype.image_preimage_coe]
  have eq : C = V ∩ P := by
    rw [show C = _ from connectedComponentIn_eq_image hx, ← heP, Subtype.image_preimage_coe]
  have hclosed : IsClosed (f ⁻¹' C) := by
    have key : f ⁻¹' C = (D ∩ T) ∩ f ⁻¹' P := by
      rw [eq, preimage_inter, he'] at hs ⊢
      exact Set.ext fun _ ↦ ⟨fun h ↦ ⟨⟨hs h, h.1.2⟩, h.2⟩,
        fun h ↦ ⟨⟨hdu h.1.1, h.1.2⟩, h.2⟩⟩
    rw [key]
    exact (hd.inter ht).inter (hp.preimage hf)
  have hcl : IsClopen (f ⁻¹' C) := ⟨hclosed, hv.connectedComponentIn.preimage hf⟩
  have hfull := hcl.eq_univ ⟨x, mem_connectedComponentIn hx⟩
  exact hu (eq_univ_of_univ_subset (hfull ▸ hs.trans hdu))

end TopologyByExample
