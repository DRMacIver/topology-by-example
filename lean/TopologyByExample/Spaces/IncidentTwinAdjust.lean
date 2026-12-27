/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinLifts

/-!
# Prescribed constraints on a lift

A clopen lift can be made to include and exclude two disjoint
closed sets whenever its trace respects the same constraints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology Space

variable (G : Graph)

theorem open_enlarge {U V : Set G.Space} (ho : IsOpen U) (h : U ⊆ V)
    (hs : old ⁻¹' V ⊆ old ⁻¹' U) : IsOpen V := by
  rw [G.open_iff, Subset.antisymm hs (preimage_mono h)]
  refine ⟨(G.open_iff.mp ho).1, fun a i ha ↦ ?_⟩
  obtain ⟨k, hk⟩ := (G.open_iff.mp ho).2 a i (hs ha)
  exact ⟨k, fun e he hl ↦ h (hk e he hl)⟩

theorem constrained {T : Set G.base.Space} (ht : IsClopen T)
    (hc : (G.common T).Countable) {A B : Set G.Space} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (h₁ : old ⁻¹' A ⊆ T) (h₂ : old ⁻¹' B ⊆ Tᶜ) :
    ∃ V : Set G.Space, IsClopen V ∧ old ⁻¹' V = T ∧ A ⊆ V ∧ B ⊆ Vᶜ := by
  obtain ⟨U, hu, rfl⟩ := G.lift_clopen ht hc
  let V := (U ∪ A) \ B
  have he : old ⁻¹' V = old ⁻¹' U := by
    ext x
    exact ⟨fun h ↦ h.1.elim id (fun ha ↦ h₁ ha),
      fun h ↦ ⟨Or.inl h, fun hb ↦ h₂ hb h⟩⟩
  refine ⟨V, ⟨isOpen_compl_iff.mp ?_, ?_⟩, he, fun x hx ↦
    ⟨Or.inr hx, disjoint_left.mp hd hx⟩, fun x hx h ↦ h.2 hx⟩
  · refine G.open_enlarge (hu.1.union ha).isOpen_compl
      (compl_subset_compl.mpr sdiff_subset) ?_
    rw [preimage_compl, he, preimage_compl, preimage_union, union_eq_self_of_subset_right h₁]
  refine G.open_enlarge (hu.2.sdiff hb) (sdiff_subset_sdiff_left subset_union_left) ?_
  rw [he]
  exact fun _ h ↦ ⟨h, fun hb ↦ h₂ hb h⟩

end TopologyByExample.IncidentTwins.Graph
