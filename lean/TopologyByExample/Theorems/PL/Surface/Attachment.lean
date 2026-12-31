/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Prune
public import TopologyByExample.Theorems.PL.Surface.Triples

/-!
# How a boundary triangle meets the other triangles

A triangle on the boundary of a dual-connected family meets the remainder
along at least one edge unless it is the only triangle. With edge multiplicity
at most two, each shared edge is exposed in the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

namespace Surface

variable {V : Type*} {A B : Finset (Finset V)} {e t : Finset V}

/-- Every exposed edge belongs to the complex. -/
theorem Exposed.mem (h : Exposed A e) : e ∈ spanned A :=
  ⟨card_pos.mp (by rw [h.1]; decide), h.exists⟩

/-- If an edge is exposed on a triangle outside a subfamily,
that subfamily omits it. -/
theorem Exposed.notMem (h : Exposed B e) (hAB : A ⊆ B)
    (htB : t ∈ B) (htA : t ∉ A) (het : e ⊆ t) : e ∉ spanned A := by
  rintro ⟨_, s, hs, hes⟩
  exact htA (h.unique (hAB hs) hes htB het ▸ hs)

variable [DecidableEq V] {a b c : V}

/-- Every edge on an attached triangle is exposed in the remainder if it occurs there. -/
theorem exposed_of_attachment (hthin : Thin (insert t A)) (ht : t ∉ A)
    (he : e.card = 2) (het : e ⊆ t) (heA : e ∈ spanned A) : Exposed A e := by
  obtain ⟨_, s, hs, hes⟩ := heA
  exact hthin.exposed_of_cross (subset_insert _ _) he hs hes (mem_insert_self _ _) het ht

/-- An attached triangle meets the remainder along an edge. -/
theorem DualConnected.shared_edge (hc : DualConnected (insert t A))
    (ht : t ∉ A) (hne : A.Nonempty) : ∃ e ⊆ t, e.card = 2 ∧ e ∈ spanned A := by
  have hne' : A ≠ insert t A := fun h ↦ ht (h.symm ▸ mem_insert_self _ _)
  obtain ⟨s, hs, r, hr, e, he, hes, her, hr'⟩ :=
    hc.cross (subset_insert _ _) hne hne'
  obtain rfl := (mem_insert.mp hr).resolve_right hr'
  exact ⟨e, her, he, ⟨card_pos.mp (by rw [he]; decide), s, hs, hes⟩⟩

/-- Label a boundary triangle by its one or two edges shared with the remainder. -/
theorem attachment_cases (ht3 : t.card = 3) (hthin : Thin (insert t A))
    (hc : DualConnected (insert t A)) (hr : OnRim (insert t A) t)
    (ht : t ∉ A) (hne : A.Nonempty) :
    ∃ a b c, Triple a b c ∧ t = {a, b, c} ∧
      ((Exposed A {a, b} ∧ {a, c} ∉ spanned A ∧ {b, c} ∉ spanned A) ∨
       (Exposed A {a, c} ∧ Exposed A {b, c} ∧ {a, b} ∉ spanned A)) := by
  obtain ⟨e, het, he⟩ := hr
  have hem := he.notMem (subset_insert _ _) (mem_insert_self _ _) ht het
  obtain ⟨a, b, c, h, rfl, rfl⟩ := name_triangle ht3 he.1 het
  have hx : {a, c} ∈ spanned A → Exposed A {a, c} :=
    exposed_of_attachment hthin ht (card_pair_eq_two_iff.mpr h.ac)
      (insert_subset_insert _ (subset_insert _ _))
  have hy : {b, c} ∈ spanned A → Exposed A {b, c} :=
    exposed_of_attachment hthin ht (card_pair_eq_two_iff.mpr h.bc) (subset_insert _ _)
  by_cases h₁ : {a, c} ∈ spanned A
  · by_cases h₂ : {b, c} ∈ spanned A
    · exact ⟨a, b, c, h, rfl, .inr ⟨hx h₁, hy h₂, hem⟩⟩
    · refine ⟨a, c, b, h.swap, ?_, .inl ⟨hx h₁, hem, ?_⟩⟩
      · rw [pair_comm b c]
      · rwa [pair_comm]
  · obtain ⟨f, hf, hf2, hfm⟩ := hc.shared_edge ht hne
    have h₂ : {b, c} ∈ spanned A := by
      rcases h.edge_cases hf2 hf with rfl | rfl | rfl
      · exact (hem hfm).elim
      · exact (h₁ hfm).elim
      · exact hfm
    refine ⟨b, c, a, h.rotate, ?_, .inl ⟨hy h₂, ?_, ?_⟩⟩
    · rw [insert_comm a b, pair_comm a c]
    · rwa [pair_comm]
    · rwa [pair_comm]

end Surface

end TopologyByExample.PL
