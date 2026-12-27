/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Puncture
import Mathlib.Tactic.TypeStar

/-!
# Reducing separation to local cuts

If two disjoint closed connected sets cannot be separated by a
countable frontier, after the simultaneous deletion a component still
meets both. A small open connected part of that component outside
the two sets then has no local cut point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B U V : Set X} {x y : X}

/-- A countable deletion separating two connected sets gives a
countable frontier separating them. -/
theorem separation_of_not_linked {D : Set X} (hd : D.Countable)
    (hdf : Disjoint D (A ∪ B)) (ha : IsConnected A) (hb : IsConnected B)
    (hx : x ∈ A) (hy : y ∈ B) (hn : ¬Linked Dᶜ x y) :
    ∃ U : Set X, OpenSide U ∧ A ⊆ U ∧ Disjoint (closure U) B := by
  unfold Linked at hn
  push Not at hn
  obtain ⟨U, hu, hxu, hyu⟩ := hn
  have hA : A ⊆ Dᶜ := fun _ h₁ h₂ ↦ disjoint_left.mp hdf h₂ (Or.inl h₁)
  have hB : B ⊆ Dᶜ := fun _ h₁ h₂ ↦ disjoint_left.mp hdf h₂ (Or.inr h₁)
  refine ⟨U, ⟨hu.1, hd.mono (fun z hz ↦ by_contra fun e ↦
    disjoint_left.mp hu.frontier hz e)⟩,
    fun _ he ↦ linked_of_preconnected ha.2 hA hx he U hu hxu, ?_⟩
  exact disjoint_left.mpr fun _ he he' ↦ hyu (linked_of_preconnected hb.2 hB he' hy
    U hu (hu.2 ⟨he, hB he'⟩))

variable [T1Space X]

/-- An open subset of a connected subspace with at least one point
outside it has at least two points if it has any. -/
theorem two_of_open (ha : IsConnected A) (hu : IsOpen U)
    (hx : x ∈ A ∩ U) (hy : y ∈ A) (hyu : y ∉ U) : (A ∩ U).Nontrivial := by
  apply (nontrivial_iff_ne_singleton hx).mpr
  intro he
  have hs : A ⊆ U ∪ ({x} : Set X)ᶜ := by
    intro z _
    by_cases h : z = x
    · exact Or.inl (h.symm ▸ hx.2)
    · exact Or.inr h
  have hym : y ∈ ({x} : Set X)ᶜ := (hs hy).resolve_left hyu
  obtain ⟨z, hz, hzu, hzx⟩ := ha.2 _ _ hu isClosed_singleton.isOpen_compl hs
    ⟨x, hx⟩ ⟨y, hy, hym⟩
  exact hzx (he ▸ (show z ∈ A ∩ U from ⟨hz, hzu⟩))

variable [CompletelyNormalSpace X] [LocallyConnectedSpace X] [SecondCountableTopology X]

private theorem remaining_part {D F : Set X} (h : Hereditary X) (hd : D.Countable)
    (hf : Disjoint D F) (hs : ∀ W ∈ countableBasis X, Stable F D W)
    (ha : A = connectedComponentIn Dᶜ x ∩ U) (hu : IsOpen U)
    (hu' : U ⊆ Fᶜ) : NoLocalCuts A := by
  intro T ht hc p
  by_cases hp : p ∈ T
  · obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ht
    let C : Set X := (Subtype.val : A → X) '' (Subtype.val ⁻¹' V)
    have he : C = connectedComponentIn Dᶜ x ∩ (U ∩ V) := by
      rw [← inter_assoc, ← ha]
      ext z
      exact ⟨by rintro ⟨t, h, rfl⟩; exact ⟨t.property, h⟩,
        fun hz ↦ ⟨⟨z, hz.1⟩, hz.2, rfl⟩⟩
    have hcp : p.val ∈ C := ⟨p, hp, rfl⟩
    have hcf := hu' ((ha ▸ p.property : p.val ∈ connectedComponentIn Dᶜ x ∩ U).2)
    rw [← IsInducing.subtypeVal.isPreconnected_image, image_sdiff Subtype.val_injective,
      image_singleton]
    exact h.stable_puncture hd hf hs he (hu.inter hv)
      (hc.image _ continuous_subtypeVal.continuousOn) hcp hcf
  · rw [show T \ {p} = T from Subset.antisymm sdiff_subset
      (fun _ he ↦ ⟨he, fun h' ↦ hp ((mem_singleton_iff.mp h') ▸ he)⟩)]
    exact hc.2

/-- A failure of countable separation forces a nontrivial connected
subspace without local cut points. -/
theorem Hereditary.no_cuts_of_failure (h : Hereditary X) (ha : IsConnected A)
    (hb : IsConnected B) (ha' : IsClosed A) (hb' : IsClosed B) (hd : Disjoint A B)
    (hn : ¬∃ U : Set X, OpenSide U ∧ A ⊆ U ∧ Disjoint (closure U) B) :
    ∃ T : Set X, IsConnected T ∧ T.Nontrivial ∧ NoLocalCuts T := by
  obtain ⟨x, hx⟩ := ha.1
  obtain ⟨y, hy⟩ := hb.1
  obtain ⟨D, hc, hf, -, hs⟩ := stable_basis (A ∪ B)
  have hl : Linked Dᶜ x y :=
    by_contra fun he ↦ hn (separation_of_not_linked hc hf ha hb hx hy he)
  let S := connectedComponentIn Dᶜ x
  have hxD : x ∈ Dᶜ := fun h' ↦ disjoint_left.mp hf h' (Or.inl hx)
  have hyD : y ∈ Dᶜ := fun h' ↦ disjoint_left.mp hf h' (Or.inr hy)
  have hS : IsConnected S := isConnected_connectedComponentIn_iff.mpr hxD
  have hxs : x ∈ S := mem_connectedComponentIn hxD
  have hys : y ∈ S := h.component hxD hyD hl
  have hm : ¬ S ⊆ A ∪ B := by
    intro he
    obtain ⟨z, hz, hza, hzb⟩ := hS.2 _ _ ha'.isOpen_compl hb'.isOpen_compl
      (fun z hm ↦ (he hm).elim (fun va ↦ Or.inr (fun vb ↦ disjoint_left.mp hd va vb))
        (fun vb ↦ Or.inl (fun va ↦ disjoint_left.mp hd va vb)))
      ⟨y, hys, fun e ↦ disjoint_left.mp hd e hy⟩ ⟨x, hxs, fun e ↦ disjoint_left.mp hd hx e⟩
    exact (he hz).elim hza hzb
  obtain ⟨z, hz, hz'⟩ := not_subset.mp hm
  obtain ⟨U, hu, hzu, hus, ht⟩ := h.shrink hS hz (ha'.union hb').isOpen_compl hz'
  exact ⟨S ∩ U, ht, two_of_open hS hu ⟨hz, hzu⟩ hxs (fun h' ↦ hus h' (Or.inl hx)),
    remaining_part h hc hf hs rfl hu hus⟩

end TopologyByExample.HlcDimension
