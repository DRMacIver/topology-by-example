/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Flags

/-!
# Faces of an order complex

The carrier of a weakly increasing list is a chain. The full
subcomplex on a face is the order complex of a finite totally
ordered set, with a greatest vertex when nonempty.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Flags

variable {P : Type} [PartialOrder P] {s t : Finset P}

/-- A face, allowing the empty face. -/
def Face (s : Finset P) : Prop := ∀ x ∈ s, ∀ y ∈ s, x ≤ y ∨ y ≤ x

theorem Face.mono (h : Face t) (hs : s ⊆ t) : Face s :=
  fun x hx y hy ↦ h x (hs hx) y (hs hy)

theorem Face.largest (h : Face s) (hs : s.Nonempty) : ∃ a ∈ s, ∀ x ∈ s, x ≤ a := by
  classical
  induction s using Finset.induction_on with
  | empty => exact (Finset.not_nonempty_empty hs).elim
  | @insert a s _ ih =>
    have ha := Finset.mem_insert_self a s
    by_cases he : s.Nonempty
    · obtain ⟨b, hb, hu⟩ := ih (h.mono (Finset.subset_insert _ _)) he
      have hb' : b ∈ insert a s := Finset.mem_insert_of_mem hb
      rcases h a ha b hb' with hab | hba
      · refine ⟨b, hb', fun x hx ↦ ?_⟩
        rcases Finset.mem_insert.mp hx with rfl | h'
        · exact hab
        · exact hu x h'
      · refine ⟨a, ha, fun x hx ↦ ?_⟩
        rcases Finset.mem_insert.mp hx with rfl | h'
        · exact le_rfl
        · exact (hu x h').trans hba
    · refine ⟨a, ha, fun x hx ↦ ?_⟩
      exact ((Finset.mem_insert.mp hx).resolve_right fun hx' ↦ he ⟨x, hx'⟩).le

open Classical in
/-- The support of an ordered list. -/
def vertices {V : Type} [Fintype V] (x : V → P) : Finset P := Finset.univ.image x

omit [PartialOrder P] in
theorem mem_vertices {V : Type} [Fintype V] {x : V → P} {p : P} :
    p ∈ vertices x ↔ ∃ i, x i = p := by
  classical
  simp [vertices]

theorem face_vertices {V : Type} [LinearOrder V] [Fintype V] (x : V →o P) :
    Face (vertices x) := by
  intro a ha b hb
  obtain ⟨i, rfl⟩ := mem_vertices.mp ha
  obtain ⟨j, rfl⟩ := mem_vertices.mp hb
  exact (le_total i j).imp (fun h ↦ x.monotone h) (fun h ↦ x.monotone h)

/-- Flags with all entries in a given subset. -/
def small (s : Finset P) : (Flags P).Subcomplex where
  obj k := {x : Vtx k →o P | ∀ i, x i ∈ s}
  map d _ h i := h (d.unop.toOrderHom i)

theorem small_inf [DecidableEq P] (s t : Finset P) :
    small (s ⊓ t) = small s ⊓ small t := by
  ext k x
  exact ⟨fun h ↦ ⟨fun i ↦ (Finset.mem_inter.mp (h i)).1, fun i ↦ (Finset.mem_inter.mp (h i)).2⟩,
    fun h i ↦ Finset.mem_inter.mpr ⟨h.1 i, h.2 i⟩⟩

variable [Fintype P]

open Classical in
/-- The family of all faces. -/
def faces (P : Type) [PartialOrder P] [Fintype P] : Finset (Finset P) :=
  Finset.univ.filter Face

theorem mem_faces : s ∈ faces P ↔ Face s := by
  classical
  simp [faces]

theorem small_cover (P : Type) [PartialOrder P] [Fintype P] :
    (faces P).sup small = ⊤ := by
  rw [← top_le_iff]
  intro k x _
  change Vtx k →o P at x
  exact (Finset.le_sup (f := small) (mem_faces.mpr (face_vertices x))) k
    (show x ∈ (small (vertices x)).obj k from fun i ↦ mem_vertices.mpr ⟨i, rfl⟩)

end Flags

end TopologyByExample.CellLike
