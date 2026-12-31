/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Attachment

/-!
# Changes to the exposed boundary in a shelling

When a triangle is attached, its shared edges cease to be exposed
and the other edges become exposed. The formulas here track exactly
which edges remain untouched.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

namespace Surface

variable {V : Type*} {A : Finset (Finset V)} {t e s : Finset V} {a b c : V}

/-- Every face of a boundary edge is a face of the original complex. -/
theorem boundary_le [Finite V] (A : Finset (Finset V)) : spanned (rim A) ≤ spanned A := by
  rintro _ ⟨hs, e, he, hse⟩
  exact ((spanned A).isRelLowerSet_faces (mem_rim.mp he).mem).2 hse hs

/-- A missing face prevents any larger face. -/
theorem notMem_spanned_of_subset (hs : s ∉ spanned A) (hst : s ⊆ t) (hne : s.Nonempty) :
    t ∉ spanned A := fun h ↦ hs (((spanned A).isRelLowerSet_faces h).2 hst hne)

/-- A missing face prevents an entire triangle from being present. -/
theorem notMem_family_of_subset (hs : s ∉ spanned A) (hst : s ⊆ t) (hne : s.Nonempty) :
    t ∉ A := fun h ↦ hs ⟨hne, t, h, hst⟩

/-- A missing vertex rules out an incident face. -/
theorem notMem_spanned_of_vertex (hc : {c} ∉ spanned A) (hct : c ∈ t) : t ∉ spanned A :=
  notMem_spanned_of_subset hc (singleton_subset_iff.mpr hct) (singleton_nonempty _)

variable [DecidableEq V]

/-- An exposed edge after an attachment is either new or untouched. -/
theorem exposed_insert_iff (ht : t ∉ A) :
    Exposed (insert t A) e ↔
      (e.card = 2 ∧ e ⊆ t ∧ e ∉ spanned A) ∨ (Exposed A e ∧ ¬e ⊆ t) := by
  constructor
  · intro h
    by_cases het : e ⊆ t
    · exact Or.inl ⟨h.1, het, h.notMem (subset_insert _ _) (mem_insert_self _ _) ht het⟩
    · obtain ⟨s, hs, hes⟩ := h.exists
      have hs' : s ∈ A := (mem_insert.mp hs).resolve_left (fun g ↦ het (g ▸ hes))
      exact Or.inr ⟨exposed_of_unique h.1 hs' hes fun _ hu heu ↦
        h.unique (mem_insert_of_mem hu) heu hs hes, het⟩
  · rintro (⟨he, het, hne⟩ | ⟨he, het⟩)
    · refine exposed_of_unique he (mem_insert_self _ _) het fun s hs hes ↦ ?_
      exact (mem_insert.mp hs).resolve_right fun g ↦ hne
        ⟨card_pos.mp (by rw [he]; decide), s, g, hes⟩
    · obtain ⟨s, hs, hes⟩ := he.exists
      refine exposed_of_unique he.1 (mem_insert_of_mem hs) hes fun r hr her ↦ ?_
      exact he.unique ((mem_insert.mp hr).resolve_left (fun g ↦ het (g ▸ her))) her hs hes


variable [Finite V]

/-- All three sides of the initial triangle are exposed. -/
theorem rim_triangle (h : Triple a b c) :
    rim ({{a, b, c}} : Finset (Finset V)) = {{a, b}, {a, c}, {b, c}} := by
  rw [← h.edges]
  ext e
  rw [mem_rim, mem_powersetCard]
  constructor
  · intro g
    obtain ⟨t, ht, het⟩ := g.exists
    exact ⟨mem_singleton.mp ht ▸ het, g.1⟩
  · rintro ⟨het, he⟩
    exact exposed_of_unique he (mem_singleton_self _) het fun _ hs _ ↦ mem_singleton.mp hs

private theorem rim_insert_iff (h : Triple a b c) (ht : ({a, b, c} : Finset V) ∉ A) :
    e ∈ rim (insert {a, b, c} A) ↔
      ((e = {a, b} ∨ e = {a, c} ∨ e = {b, c}) ∧ e ∉ spanned A) ∨
      (e ∈ rim A ∧ ¬(e = {a, b} ∨ e = {a, c} ∨ e = {b, c})) := by
  have mem : (e = {a, b} ∨ e = {a, c} ∨ e = {b, c}) ↔
      e ⊆ {a, b, c} ∧ e.card = 2 := by
    rw [← mem_powersetCard, h.edges, mem_insert, mem_insert, mem_singleton]
  rw [mem, mem_rim, exposed_insert_iff ht, mem_rim]
  refine or_congr ?_ (and_congr_right fun g ↦ ?_)
  · exact ⟨fun g ↦ ⟨⟨g.2.1, g.1⟩, g.2.2⟩, fun g ↦ ⟨g.1.2, g.1.1, g.2⟩⟩
  · rw [and_iff_left g.1]

/-- Attachment along one edge replaces it by the other two edges. -/
theorem rim_edge (h : Triple a b c) (he : Exposed A {a, b}) (hc : {c} ∉ spanned A) :
    rim (insert {a, b, c} A) = insert {a, c} (insert {b, c} ((rim A).erase {a, b})) := by
  have hx : {a, c} ∉ spanned A :=
    notMem_spanned_of_vertex hc (mem_insert_of_mem (mem_singleton_self _))
  have hy : {b, c} ∉ spanned A :=
    notMem_spanned_of_vertex hc (mem_insert_of_mem (mem_singleton_self _))
  have ht := notMem_family_of_subset hy (subset_insert a _) (insert_nonempty _ _)
  have hab := he.mem
  ext e
  rw [rim_insert_iff h ht, mem_insert, mem_insert, mem_erase]
  grind

/-- Attachment along two edges replaces them by the third. -/
theorem rim_corner (h : Triple a b c) (hx : Exposed A {a, c}) (hy : Exposed A {b, c})
    (he : {a, b} ∉ spanned A) :
    rim (insert {a, b, c} A) = insert {a, b} (((rim A).erase {a, c}).erase {b, c}) := by
  have ht : ({a, b, c} : Finset V) ∉ A :=
    notMem_family_of_subset he (insert_subset_insert _
      (singleton_subset_iff.mpr (mem_insert_self _ _))) (insert_nonempty _ _)
  have hac := hx.mem
  have hbc := hy.mem
  ext e
  rw [rim_insert_iff h ht, mem_insert, mem_erase, mem_erase]
  grind

end Surface

end TopologyByExample.PL
