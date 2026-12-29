/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Model

/-!
# A common working region for chart contacts

All changes will be supported where both charts are available and admit
compact transition models. The same region works after either chart is
moved inside it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation

variable {X : Type} [MetricSpace X] {a b : P → X} {D : Set P} {O : Set X}

/-- An open part of both charts containing all contacts on the two
panels and admitting compact models throughout. -/
structure Region (a b : P → X) (D : Set P) (O : Set X) : Prop where
  /-- The allowed support is open. -/
  isOpen : IsOpen O
  /-- Every panel contact is in the region. -/
  cover : a '' D ∩ b '' D ⊆ O
  /-- The first chart contains the region. -/
  left : O ⊆ range a
  /-- The second chart contains the region. -/
  right : O ⊆ range b
  /-- Compact models for all transitions in the region. -/
  models : ∀ x, a x ∈ O → Model a b x

theorem Region.reverse (h : Region a b D O) (hb : IsOpenEmbedding b) :
    Region b a D O := by
  refine ⟨h.isOpen, by rw [inter_comm]; exact h.cover, h.right, h.left, fun y hy ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.left hy
  exact (h.models x (hx.symm ▸ hy)).reverse hb.injective hx

theorem Region.change (h : Region a b D O) (hb : IsOpenEmbedding b)
    {G : X ≃ₜ X} (hg : Inside G O) : Region (G ∘ a) b D O := by
  refine ⟨h.isOpen, ?_, ?_, h.right, fun x hx ↦ ?_⟩
  · rintro _ ⟨⟨x, hx, rfl⟩, hy⟩
    by_cases hax : a x ∈ O
    · exact hg.maps hax
    rw [comp_apply, hg.fix hax] at hy ⊢
    exact h.cover ⟨mem_image_of_mem _ hx, hy⟩
  · intro y hy
    obtain ⟨x, hx⟩ := h.left (hg.symm.maps hy)
    exact ⟨x, G.eq_symm_apply.mp hx⟩
  have hax : a x ∈ O := by
    by_contra hn
    rw [comp_apply, hg.fix hn] at hx
    exact hn hx
  exact (h.models _ hax).change hb (hg.mono h.right)

/-- A contact condition gives a common region with compact closure
contained in a prescribed open set. -/
theorem region_of_contacts [CompactSpace X] (ha : IsOpenEmbedding a)
    (hb : IsOpenEmbedding b) (hd : IsCompact D) (ho : IsOpen O)
    (hs : ∀ x ∈ D, ∀ y ∈ D, a x = b y → a x ∈ O ∧ Model a b x) :
    ∃ W, Region a b D W ∧ closure W ⊆ O := by
  let T := {x | Model a b x}
  have hu := (ho.inter hb.isOpen_range).inter (ha.isOpenMap T (Model.isOpen _ _))
  have hsub : a '' D ∩ b '' D ⊆ (O ∩ range b) ∩ a '' T := by
    rintro _ ⟨⟨x, hx, rfl⟩, ⟨y, hy, he⟩⟩
    obtain ⟨h₁, h₂⟩ := hs x hx y hy he.symm
    exact ⟨⟨h₁, y, he⟩, x, h₂, rfl⟩
  obtain ⟨W, hw, hw', hv, -⟩ := exists_open_between_and_isCompact_closure
    ((hd.image ha.continuous).inter_right (hd.image hb.continuous).isClosed) hu hsub
  have h (z) (hz : z ∈ W) := hv (subset_closure hz)
  refine ⟨W, ⟨hw, hw', fun z hz ↦ image_subset_range _ _ (h z hz).2,
    fun z hz ↦ (h z hz).1.2, fun x hx ↦ ?_⟩, fun z hz ↦ (hv hz).1.1⟩
  obtain ⟨y, hy, he⟩ := (h _ hx).2
  exact ha.injective he ▸ hy

end TopologyByExample.FixedPointIndex.Stations
