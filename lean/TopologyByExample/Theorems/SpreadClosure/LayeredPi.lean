/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.PiBase
public import TopologyByExample.Theorems.LayeredTopology

/-!
# Countable modifications of layered topologies

At a point of layer p it suffices to test a local π-base of
the ground space restricted to layers above p. This works
even when no countable family of labels is cofinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open Sapirovskii CountableModification Cardinals

variable {X P : Type} [TopologicalSpace X] {ℓ : X → P}

/-- The countable modification of a layered space. -/
abbrev Modified (ℓ : X → P) := CountableModification (Layered ℓ)

/-- Change the topology while keeping the underlying point. -/
def tag (ℓ : X → P) : X ≃ Modified ℓ := (Layered.equiv ℓ).symm.trans of

variable [Preorder P]

/-- Forgetting both refinements is continuous. -/
theorem continuous_forget : Continuous (tag ℓ).symm :=
  Layered.continuous_base.comp continuous_symm

/-- The basic slices of the original layered topology. -/
def slice (ℓ : X → P) (p : P) (b : Set X) : Set (Modified ℓ) :=
  {z | (tag ℓ).symm z ∈ b ∧ p ≤ ℓ ((tag ℓ).symm z)}

/-- Basic slices stay open. -/
theorem slice_open {b : Set X} (hb : IsOpen b) (p : P) : IsOpen (slice ℓ p b) :=
  (Layered.isOpen_above (ℓ := ℓ) hb p).preimage continuous_symm

variable [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]

/-- The basic slices above the label of a point form a local π-base
even in the countable modification. -/
theorem slice_local {x : X} {B : Set (Set X)} (hb : IsLocalPiBase x B)
    (hc : B.Countable) :
    IsLocalPiBase (tag ℓ x) (slice ℓ (ℓ x) '' B) := by
  let f (b : Set X) := {z : Layered ℓ | z.base ∈ b ∧ ℓ x ≤ ℓ z.base}
  have ho : IsLocalPiBase (⟨x⟩ : Layered ℓ) (f '' B) := by
    refine ⟨?_,fun U hu hx ↦ ?_⟩
    · rintro _ ⟨b,h,rfl⟩
      obtain ⟨h₁,h₂⟩ := hb.1 b h
      obtain ⟨y,hy,he⟩ := Layered.exists_mem_layer (ℓ := ℓ) h₁ h₂ (ℓ x)
      exact ⟨Layered.isOpen_above h₁ _,⟨y⟩,hy,he.ge⟩
    obtain ⟨V,hv,hxv,hvu⟩ := Layered.mem_nhds_iff'.mp (hu.mem_nhds hx)
    obtain ⟨b,h,hbv⟩ := hb.2 V hv hxv
    exact ⟨_,mem_image_of_mem f h,fun z hz ↦ hvu z (hbv hz.1) hz.2⟩
  have hm := local_piBase ho (hc.image f)
  rw [image_image] at hm
  exact hm

/-- No bound on the number of layers is required for the local property. -/
theorem piCharacter [h : CountablePiCharacter X] : CountablePiCharacter (Modified ℓ) := by
  constructor
  intro z
  obtain ⟨x,rfl⟩ := (tag ℓ).surjective z
  obtain ⟨B,hb,hc⟩ := h.out x
  exact ⟨_,slice_local hb hc,hc.image _⟩

/-- Every nonempty open set in the modification contains a whole slice. -/
theorem refine_slice {B : Set (Set X)} (hb : IsPiBase B) (hc : B.Countable)
    {U : Set (Modified ℓ)} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ b ∈ B, ∃ p, slice ℓ p b ⊆ U := by
  obtain ⟨z,hz⟩ := hn
  obtain ⟨x,rfl⟩ := (tag ℓ).surjective z
  have hl : IsLocalPiBase x B := ⟨hb.1,fun v hv hx ↦ hb.2 v hv ⟨x,hx⟩⟩
  obtain ⟨_,⟨b,h,rfl⟩,hs⟩ := (slice_local hl hc).2 U hu hz
  exact ⟨b,h,_,hs⟩

end TopologyByExample.SpreadClosure
