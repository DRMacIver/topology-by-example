/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Data.Fintype.Card

/-!
# Surjective maps with finitely many components

A continuous surjection of a space with finitely many connected
components permutes them. For completely invariant subsets this
gives a test for the number of components by looking at a single
preimage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {f : X → X} {S : Set X}

/-- A surjection permutes the connected components of a space
with only finitely many of them. -/
theorem bijective_connectedComponentsMap_of_finite [Finite (ConnectedComponents X)]
    (hf : Continuous f) (hs : Surjective f) : Bijective hf.connectedComponentsMap := by
  have h := hf.connectedComponentsMap_surjective hs
  exact ⟨Finite.injective_iff_surjective.mpr h, h⟩

/-- Complete invariance and finiteness force the full preimage
of an image component to equal the original component. -/
theorem preimage_connectedComponentIn_of_finite [Finite (ConnectedComponents S)]
    (hf : ContinuousOn f S) (hs : SurjOn f S S) (hm : ∀ x, f x ∈ S ↔ x ∈ S)
    {x : X} (hx : x ∈ S) :
    f ⁻¹' connectedComponentIn S (f x) = connectedComponentIn S x := by
  let g : S → S := fun z ↦ ⟨f z, (hm z).mpr z.property⟩
  have hg : Continuous g := hf.domRestrict.subtype_mk _
  have hgs : Surjective g := by
    intro y
    obtain ⟨z, hz, he⟩ := hs y.property
    exact ⟨⟨z, hz⟩, Subtype.ext he⟩
  have hi := (bijective_connectedComponentsMap_of_finite hg hgs).injective
  rw [connectedComponentIn_eq_image ((hm x).mpr hx), connectedComponentIn_eq_image hx]
  ext y
  constructor
  · rintro ⟨b, hb, he⟩
    have hy : y ∈ S := (hm y).mp (he ▸ b.property)
    have hb' : g ⟨y, hy⟩ = b := Subtype.ext he.symm
    refine ⟨⟨y, hy⟩, ConnectedComponents.coe_eq_coe'.mp (hi ?_), rfl⟩
    rw [Continuous.connectedComponentsMap_mk, Continuous.connectedComponentsMap_mk, hb']
    exact ConnectedComponents.coe_eq_coe'.mpr hb
  · rintro ⟨z, hz, rfl⟩
    exact ⟨g z, hg.mapsTo_connectedComponent _ hz, rfl⟩

/-- A disconnected preimage of a component witnesses infinitely many
components of a completely invariant set. -/
theorem infinite_connectedComponents_of_preimage (hf : ContinuousOn f S)
    (hs : SurjOn f S S) (hm : ∀ x, f x ∈ S ↔ x ∈ S) {y : X} (hy : y ∈ S)
    (hd : ¬IsPreconnected (f ⁻¹' connectedComponentIn S y)) :
    Infinite (ConnectedComponents S) := by
  obtain ⟨x, hx, rfl⟩ := hs hy
  by_contra! h
  rw [preimage_connectedComponentIn_of_finite hf hs hm hx] at hd
  exact hd isPreconnected_connectedComponentIn

end TopologyByExample
