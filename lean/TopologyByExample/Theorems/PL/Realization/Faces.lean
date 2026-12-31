/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
public import Mathlib.Data.Finset.Grade

/-!
# Links and vertex deletions of simplicial complexes

Work in the original vertex type, allowing unused vertices. The link at a
face has the order of strict cofaces of that face. Covers become singletons
in the link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Finset

variable {V : Type*} {K : PreAbstractSimplicialComplex V} {s t : Finset V} {v : V}

/-- A face contains a vertex. -/
theorem face_nonempty (hs : s ∈ K) : s.Nonempty :=
  (K.isRelLowerSet_faces hs).1

/-- Any nonempty subset of a face is a face. -/
theorem face_of_subset (ht : t ∈ K) (hst : s ⊆ t) (hs : s.Nonempty) : s ∈ K :=
  (K.isRelLowerSet_faces ht).2 hst hs

/-- The subcomplex of faces missing a vertex. -/
def deletion (K : PreAbstractSimplicialComplex V) (v : V) : PreAbstractSimplicialComplex V where
  faces := {s | s ∈ K ∧ v ∉ s}
  isRelLowerSet_faces := fun {_} h ↦
    ⟨face_nonempty h.1, fun _ hst ht ↦ ⟨face_of_subset h.1 hst ht, fun hv ↦ h.2 (hst hv)⟩⟩

@[simp] theorem mem_deletion : s ∈ deletion K v ↔ s ∈ K ∧ v ∉ s := Iff.rfl

theorem deletion_le (K : PreAbstractSimplicialComplex V) (v : V) : deletion K v ≤ K :=
  fun _ h ↦ h.1

theorem deletion_mono {L : PreAbstractSimplicialComplex V} (h : K ≤ L) :
    deletion K v ≤ deletion L v :=
  fun _ hs ↦ ⟨h hs.1, hs.2⟩

/-- A cover in the face order coincides with a cover in the finite subset order. -/
theorem face_covBy_iff {p q : K.faces} : p ⋖ q ↔ p.val ⋖ q.val := by
  constructor
  · refine fun h ↦ ⟨h.lt, fun t hpt htq ↦ ?_⟩
    have ht : t ∈ K := face_of_subset q.property htq.le
      ((face_nonempty p.property).mono hpt.le)
    exact h.2 (c := ⟨t, ht⟩) hpt htq
  · exact fun h ↦ ⟨h.lt, fun _ hpt htq ↦ h.2 hpt htq⟩

variable [DecidableEq V]

/-- The link consists of nonempty faces disjoint from the given set that
extend it to a face. This convention also gives the whole complex at `∅`. -/
def link (K : PreAbstractSimplicialComplex V) (s : Finset V) : PreAbstractSimplicialComplex V where
  faces := {t | t.Nonempty ∧ Disjoint t s ∧ s ∪ t ∈ K}
  isRelLowerSet_faces := fun {_} h ↦
    ⟨h.1, fun _ hst ht ↦ ⟨ht, h.2.1.mono_left hst,
      face_of_subset h.2.2 (union_subset_union_right hst) (ht.mono subset_union_right)⟩⟩

@[simp] theorem mem_link : t ∈ link K s ↔ t.Nonempty ∧ Disjoint t s ∧ s ∪ t ∈ K := Iff.rfl

theorem link_le (K : PreAbstractSimplicialComplex V) (s : Finset V) : link K s ≤ K :=
  fun _ ht ↦ face_of_subset ht.2.2 subset_union_right ht.1

theorem link_mono {L : PreAbstractSimplicialComplex V} (h : K ≤ L) :
    link K s ≤ link L s :=
  fun _ ht ↦ ⟨ht.1, ht.2.1, h ht.2.2⟩

theorem link_le_deletion (hv : v ∈ s) : link K s ≤ deletion K v :=
  fun _ ht ↦ ⟨link_le K _ ht, fun h ↦ disjoint_left.mp ht.2.1 h hv⟩

theorem link_singleton_le_deletion (K : PreAbstractSimplicialComplex V) (v : V) :
    link K {v} ≤ deletion K v :=
  link_le_deletion (mem_singleton_self _)

theorem mem_link_singleton :
    t ∈ link K {v} ↔ t.Nonempty ∧ v ∉ t ∧ insert v t ∈ K := by
  rw [mem_link, disjoint_singleton_right, singleton_union]

@[simp] theorem link_empty (K : PreAbstractSimplicialComplex V) : link K ∅ = K := by
  refine SetLike.ext fun s ↦ ?_
  rw [mem_link, empty_union]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨face_nonempty h, disjoint_empty_right _, h⟩⟩

/-- Taking a link in a link corresponds to adjoining the two disjoint vertex sets. -/
theorem link_link (h : Disjoint s t) : link (link K s) t = link K (s ∪ t) := by
  refine SetLike.ext fun u ↦ ?_
  rw [mem_link, mem_link, mem_link, disjoint_union_left, disjoint_union_right, union_assoc]
  exact ⟨fun g ↦ ⟨g.1, ⟨g.2.2.2.1.2, g.2.1⟩, g.2.2.2.2⟩,
    fun g ↦ ⟨g.1, g.2.1.2, g.1.mono subset_union_right, ⟨h.symm, g.2.1.1⟩, g.2.2⟩⟩

/-- A strict coface becomes a link face by removing the common vertices. -/
def linkOrderIso (K : PreAbstractSimplicialComplex V) (p : K.faces) :
    Set.Ioi p ≃o (link K p.val).faces where
  toFun q := ⟨q.val.val \ p.val, sdiff_nonempty.mpr (not_le_of_gt q.property),
    disjoint_sdiff_self_left, by
      rw [union_sdiff_of_subset (show p.val ⊆ q.val.val from le_of_lt q.property)]
      exact q.val.property⟩
  invFun t := ⟨⟨p.val ∪ t.val, t.property.2.2⟩, by
    obtain ⟨v, hv⟩ := t.property.1
    exact lt_of_le_not_ge (show p.val ⊆ p.val ∪ t.val from subset_union_left)
      (fun h ↦ disjoint_left.mp t.property.2.1 hv (h (mem_union_right _ hv)))⟩
  left_inv q := Subtype.ext (Subtype.ext (union_sdiff_of_subset
    (show p.val ⊆ q.val.val from le_of_lt q.property)))
  right_inv t := Subtype.ext (union_sdiff_cancel_left t.property.2.1.symm)
  map_rel_iff' := by
    intro q r
    change q.val.val \ p.val ⊆ r.val.val \ p.val ↔ q.val.val ⊆ r.val.val
    refine ⟨fun h ↦ ?_, fun h ↦ sdiff_subset_sdiff_left _ h⟩
    have hq : p.val ⊆ q.val.val := le_of_lt q.property
    have hr : p.val ⊆ r.val.val := le_of_lt r.property
    change q.val.val ⊆ r.val.val
    rw [← union_sdiff_of_subset hq, ← union_sdiff_of_subset hr]
    exact union_subset_union_right h

@[simp] theorem linkOrderIso_apply (p : K.faces) (q : Set.Ioi p) :
    (linkOrderIso K p q).val = q.val.val \ p.val := rfl

@[simp] theorem linkOrderIso_symm_apply (p : K.faces) (t : (link K p.val).faces) :
    ((linkOrderIso K p).symm t).val.val = p.val ∪ t.val := rfl

/-- The covers of a face correspond to the vertices of its link. -/
theorem covBy_iff_link_singleton (p : K.faces) (q : Set.Ioi p) :
    p ⋖ q.val ↔ ∃ v, (linkOrderIso K p q).val = {v} := by
  rw [face_covBy_iff, covBy_iff_card_sdiff_eq_one, card_eq_one, linkOrderIso_apply]
  exact and_iff_right (le_of_lt q.property)

end TopologyByExample.PL
