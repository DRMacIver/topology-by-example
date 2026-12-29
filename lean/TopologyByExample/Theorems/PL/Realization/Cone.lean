/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Faces

/-!
# Simplicial cones and closed stars

The cone on a complex adds a single vertex and all possible extensions of
faces by that vertex. For a vertex of the original complex, its closed star
is the cone on its link. The closed star and the deletion cover the complex
and meet in the link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Finset

variable {V : Type*} [DecidableEq V] {K L : PreAbstractSimplicialComplex V} {s : Finset V} {v : V}

/-- The cone with apex a specified vertex of the ambient vertex type. -/
def cone (K : PreAbstractSimplicialComplex V) (v : V) : PreAbstractSimplicialComplex V where
  faces := {s | s.Nonempty ∧ (s.erase v = ∅ ∨ s.erase v ∈ K)}
  isRelLowerSet_faces := by
    rintro s ⟨hs, h⟩
    refine ⟨hs, fun t hts ht ↦ ⟨ht, ?_⟩⟩
    have he := erase_subset_erase v hts
    rcases h with h | h
    · exact Or.inl (Finset.Subset.antisymm (h ▸ he) (empty_subset _))
    · exact or_iff_not_imp_left.mpr fun hne ↦
        face_of_subset h he (ne_empty_iff_nonempty.mp hne)

@[simp] theorem mem_cone : s ∈ cone K v ↔ s.Nonempty ∧ (s.erase v = ∅ ∨ s.erase v ∈ K) :=
  Iff.rfl

/-- Away from the apex the original faces are unchanged. -/
theorem mem_cone_of_notMem (h : v ∉ s) : s ∈ cone K v ↔ s ∈ K := by
  rw [mem_cone, erase_eq_of_notMem h]
  exact ⟨fun g ↦ g.2.resolve_left g.1.ne_empty, fun g ↦ ⟨face_nonempty g, Or.inr g⟩⟩

theorem le_cone (K : PreAbstractSimplicialComplex V) (v : V) : K ≤ cone K v :=
  fun _ hs ↦ ⟨face_nonempty hs, or_iff_not_imp_left.mpr fun h ↦
    face_of_subset hs (erase_subset _ _) (ne_empty_iff_nonempty.mp h)⟩

theorem cone_mono (h : K ≤ L) : cone K v ≤ cone L v :=
  fun _ hs ↦ ⟨hs.1, hs.2.imp_right fun ht ↦ h ht⟩

theorem singleton_mem_cone (K : PreAbstractSimplicialComplex V) (v : V) :
    {v} ∈ cone K v :=
  ⟨singleton_nonempty _, Or.inl (erase_singleton _)⟩

theorem insert_mem_cone (hs : s ∈ K) : insert v s ∈ cone K v := by
  rw [mem_cone, erase_insert_eq_erase]
  exact ⟨insert_nonempty _ _, (le_cone K v hs).2⟩

/-- All faces lying in some simplex containing a given vertex. -/
def closedStar (K : PreAbstractSimplicialComplex V) (v : V) : PreAbstractSimplicialComplex V where
  faces := {s | s.Nonempty ∧ insert v s ∈ K}
  isRelLowerSet_faces := fun {_} h ↦
    ⟨h.1, fun _ hts ht ↦ ⟨ht, face_of_subset h.2 (insert_subset_insert _ hts)
      (insert_nonempty _ _)⟩⟩

@[simp] theorem mem_closedStar : s ∈ closedStar K v ↔ s.Nonempty ∧ insert v s ∈ K := Iff.rfl

theorem closedStar_le (K : PreAbstractSimplicialComplex V) (v : V) : closedStar K v ≤ K :=
  fun _ h ↦ face_of_subset h.2 (subset_insert _ _) h.1

/-- The closed star of a vertex is the cone on its link. -/
theorem closedStar_eq_cone_link (hv : {v} ∈ K) : closedStar K v = cone (link K {v}) v := by
  refine SetLike.ext fun s ↦ ?_
  have he : insert v (s.erase v) = insert v s := insert_erase_eq_insert
  rw [mem_closedStar, mem_cone, mem_link_singleton, he]
  refine and_congr_right fun hs ↦ ⟨fun h ↦ or_iff_not_imp_left.mpr fun hne ↦
    ⟨ne_empty_iff_nonempty.mp hne, notMem_erase _ _, h⟩, ?_⟩
  rintro (h | h)
  · have e := ((erase_eq_empty_iff s v).mp h).resolve_left hs.ne_empty
    rw [e, insert_eq_of_mem (mem_singleton_self _)]
    exact hv
  · exact h.2.2

/-- The deletion meets the closed star in the link. -/
theorem deletion_inf_closedStar (K : PreAbstractSimplicialComplex V) (v : V) :
    deletion K v ⊓ closedStar K v = link K {v} := by
  refine SetLike.ext fun s ↦ ?_
  rw [mem_link_singleton]
  exact ⟨fun h ↦ ⟨h.2.1, h.1.2, h.2.2⟩, fun h ↦
    ⟨link_singleton_le_deletion K v (mem_link_singleton.mpr h), h.1, h.2.2⟩⟩

/-- The deletion and the closed star cover the complex. -/
theorem deletion_sup_closedStar (K : PreAbstractSimplicialComplex V) (v : V) :
    deletion K v ⊔ closedStar K v = K := by
  refine le_antisymm (sup_le (deletion_le K v) (closedStar_le K v)) (fun s hs ↦ ?_)
  by_cases h : v ∈ s
  · exact Or.inr ⟨face_nonempty hs, (insert_eq_of_mem h).symm ▸ hs⟩
  · exact Or.inl ⟨hs, h⟩

end TopologyByExample.PL
