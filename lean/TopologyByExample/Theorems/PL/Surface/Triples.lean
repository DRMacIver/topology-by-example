/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Triangles

/-!
# The edges and vertices of a triangle

A triangle with labeled vertices has three different edges. Counting these
edges and the singleton faces describes its contribution when attached to
a collection of triangles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

namespace Surface

variable {V : Type*} [DecidableEq V] {a b c : V} {e t : Finset V}

/-- Three pairwise distinct vertices. -/
structure Triple (a b c : V) : Prop where
  /-- The first two vertices differ. -/
  ab : a ≠ b
  /-- The first and last vertices differ. -/
  ac : a ≠ c
  /-- The last two vertices differ. -/
  bc : b ≠ c

namespace Triple

omit [DecidableEq V] in
/-- Exchange the last two vertices. -/
theorem swap (h : Triple a b c) : Triple a c b := ⟨h.ac, h.ab, h.bc.symm⟩

omit [DecidableEq V] in
/-- Cycle the three vertices. -/
theorem rotate (h : Triple a b c) : Triple b c a := ⟨h.bc, h.ab.symm, h.ac.symm⟩

/-- The cardinality formulation of distinctness. -/
theorem card (h : Triple a b c) : #({a, b, c} : Finset V) = 3 :=
  card_triple_eq_three_iff.mpr ⟨h.ab, h.ac, h.bc⟩

/-- Distinct edges through the first vertex. -/
theorem ab_ac (h : Triple a b c) : ({a, b} : Finset V) ≠ {a, c} := by
  intro he
  have hb : b ∈ ({a, c} : Finset V) := he ▸ mem_insert_of_mem (mem_singleton_self _)
  exact (mem_insert.mp hb).elim h.ab.symm (fun h' ↦ h.bc (mem_singleton.mp h'))

/-- Distinct edges through the middle vertex. -/
theorem ab_bc (h : Triple a b c) : ({a, b} : Finset V) ≠ {b, c} := by
  intro he
  have ha : a ∈ ({b, c} : Finset V) := he ▸ mem_insert_self _ _
  exact (mem_insert.mp ha).elim h.ab (fun h' ↦ h.ac (mem_singleton.mp h'))

/-- Distinct edges through the last vertex. -/
theorem ac_bc (h : Triple a b c) : ({a, c} : Finset V) ≠ {b, c} := by
  intro he
  have ha : a ∈ ({b, c} : Finset V) := he ▸ mem_insert_self _ _
  exact (mem_insert.mp ha).elim h.ab (fun h' ↦ h.ac (mem_singleton.mp h'))

/-- Enumerate the edges of a triangle. -/
theorem edges (h : Triple a b c) :
    ({a, b, c} : Finset V).powersetCard 2 = {{a, b}, {a, c}, {b, c}} := by
  symm
  apply eq_of_subset_of_card_le
  · rw [insert_subset_iff, insert_subset_iff, singleton_subset_iff]
    simp only [mem_powersetCard, card_pair_eq_two_iff, insert_subset_iff, singleton_subset_iff,
      mem_insert, mem_singleton, true_or, or_true, and_self, true_and]
    exact ⟨h.ab, h.ac, h.bc⟩
  · rw [card_powersetCard, h.card, card_triple_eq_three_iff.mpr ⟨h.ab_ac, h.ab_bc, h.ac_bc⟩]
    decide

/-- Each edge is obtained by omitting one vertex. -/
theorem edge_cases (h : Triple a b c) (he : #e = 2) (het : e ⊆ {a, b, c}) :
    e = {a, b} ∨ e = {a, c} ∨ e = {b, c} := by
  have hmem := mem_powersetCard.mpr ⟨het, he⟩
  rwa [h.edges, mem_insert, mem_insert, mem_singleton] at hmem

end Triple

/-- Label a triangle so that a specified edge occurs first. -/
theorem name_triangle (ht : t.card = 3) (he : e.card = 2) (het : e ⊆ t) :
    ∃ a b c, Triple a b c ∧ t = {a, b, c} ∧ e = {a, b} := by
  obtain ⟨c, hct, hce⟩ := exists_mem_notMem_of_card_lt_card (show e.card < t.card by
    rw [he, ht]; decide)
  obtain ⟨a, b, hab, rfl⟩ := card_eq_two.mp he
  rw [mem_insert, mem_singleton, not_or] at hce
  obtain ⟨hat, hbt⟩ := insert_subset_iff.mp het
  have h : Triple a b c := ⟨hab, Ne.symm hce.1, Ne.symm hce.2⟩
  refine ⟨a, b, c, h, Eq.symm ?_, rfl⟩
  exact eq_of_subset_of_card_le (insert_subset hat (insert_subset (singleton_subset_iff.mp hbt)
    (singleton_subset_iff.mpr hct))) (ht.trans h.card.symm).le

variable [Finite V] {A : Finset (Finset V)}

/-- Adding a simplex adds its faces at each positive level. -/
theorem cells_spanned_insert {n : ℕ} (hn : 0 < n) :
    cells (spanned (insert t A)) n = t.powersetCard n ∪ cells (spanned A) n := by
  ext e
  rw [mem_union, mem_powersetCard, mem_cells, mem_cells, mem_spanned, mem_spanned]
  constructor
  · rintro ⟨⟨hne, s, hs, hes⟩, he⟩
    rcases mem_insert.mp hs with rfl | hs
    · exact Or.inl ⟨hes, he⟩
    · exact Or.inr ⟨⟨hne, s, hs, hes⟩, he⟩
  · rintro (⟨het, he⟩ | ⟨⟨hne, s, hs, hes⟩, he⟩)
    · exact ⟨⟨card_pos.mp (he.symm ▸ hn), t, mem_insert_self _ _, het⟩, he⟩
    · exact ⟨⟨hne, s, mem_insert_of_mem hs, hes⟩, he⟩

/-- The edges after adjoining a triangle. -/
theorem Triple.edges_insert (h : Triple a b c) :
    cells (spanned (insert {a, b, c} A)) 2 =
      insert {a, b} (insert {a, c} (insert {b, c} (cells (spanned A) 2))) := by
  rw [cells_spanned_insert (by decide), h.edges, insert_union, insert_union, singleton_union]

/-- The vertices after adjoining a triangle. -/
theorem vertices_insert :
    cells (spanned (insert {a, b, c} A)) 1 =
      insert {a} (insert {b} (insert {c} (cells (spanned A) 1))) := by
  rw [cells_spanned_insert (by decide)]
  ext s
  rw [mem_union, mem_powersetCard, mem_insert, mem_insert, mem_insert]
  constructor
  · rintro (⟨hs, hs'⟩ | hs)
    · obtain ⟨d, rfl⟩ := card_eq_one.mp hs'
      rw [singleton_subset_iff, mem_insert, mem_insert, mem_singleton] at hs
      rcases hs with rfl | rfl | rfl
      · exact .inl rfl
      · exact .inr (.inl rfl)
      · exact .inr (.inr (.inl rfl))
    · exact .inr (.inr (.inr hs))
  · rintro (rfl | rfl | rfl | hs)
    · exact .inl ⟨singleton_subset_iff.mpr (mem_insert_self _ _), card_singleton _⟩
    · exact .inl ⟨singleton_subset_iff.mpr (mem_insert_of_mem (mem_insert_self _ _)),
        card_singleton _⟩
    · exact .inl ⟨singleton_subset_iff.mpr
        (mem_insert_of_mem (mem_insert_of_mem (mem_singleton_self _))), card_singleton _⟩
    · exact .inr hs

end Surface

end TopologyByExample.PL
