/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionBasic

/-!
# The local test for closure

A point outside a set belongs to its refined closure exactly
when every original neighbourhood meets it in a set that
cannot be deleted.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem closure_iff {A : Set X} {x : Space X κ} :
    x ∈ closure (toBase ⁻¹' A) ↔
      toBase x ∈ A ∨ ∀ V, IsOpen V → toBase x ∈ V → V ∩ A ∉ ideal X κ := by
  constructor
  · intro h
    refine or_iff_not_imp_left.mpr fun hx V hv hxv ha ↦ ?_
    obtain ⟨y, ⟨hyv, hn⟩, hya⟩ := mem_closure_iff.mp h _
      (isOpen_diff hv ha) ⟨hxv, fun h ↦ hx h.2⟩
    exact hn ⟨hyv, hya⟩
  rintro (hx | hs)
  · exact subset_closure hx
  refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
  obtain ⟨V, hv, hxv, E, he, -, h⟩ := IdealRefinement.mem_nhds_iff.mp hw
  obtain ⟨y, ⟨hyv, hya⟩, hn⟩ := not_subset.mp
    (fun hsub : V ∩ A ⊆ E ↦ hs _ hv hxv (mem_mono he hsub))
  exact ⟨toBase.symm y, h ⟨hyv, hn⟩, hya⟩

theorem not_tight {A : Set X} {p : X} (hp : p ∉ A) (ha : IsNowhereDense A)
    (h : ∀ V, IsOpen V → p ∈ V → max ℵ₀ κ < #(V ∩ A : Set X)) :
    ¬CountablyTightSpace (Space X κ) := by
  intro H
  let q : Space X κ := toBase.symm p
  have hx : q ∈ closure (toBase ⁻¹' A) := closure_iff.mpr
    (.inr fun V hv hx hE ↦ (h V hv hx).not_ge (mem_ideal.mp hE).2)
  obtain ⟨C, hc, hct, hq⟩ := H.out _ _ hx
  have hn := ha.mono (image_subset_iff.mpr hc)
  have he : toBase '' C ∈ ideal X κ := countable_mem hn (hct.image toBase)
  have hs := isClosed_of_mem he
  rw [preimage_image_eq _ toBase.injective] at hs
  exact hp (hc (closure_minimal Subset.rfl hs hq))

end TopologyByExample.ThinDeletion
