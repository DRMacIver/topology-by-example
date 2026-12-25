/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Projection
public import Mathlib.Data.Set.Finite.Basic

/-!
# A finite-support forcing with explicit dependencies

The names of the stage conditions have fixed ground labels. The order between
two labels is a Boolean value over the preceding coordinates. At each stage the
carrier of the preceding preorder is the same type of finite assignments.
It ignores all labels outside its domain. This avoids repeated changes of type
when restricting to smaller diagrams.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation

/-- A well-founded transitive dependency relation on the coordinates. -/
structure Layout (I : Type u) where
  /-- Coordinates used to determine the order at a stage. -/
  past : I → Set I
  /-- Iteration proceeds along this relation. -/
  wf : WellFounded fun i j => i ∈ past j
  /-- Include the dependencies of every dependency. -/
  down : ∀ {i j}, i ∈ past j → past i ⊆ past j

/-- A set of coordinates containing all the earlier ones that it uses. -/
structure Window {I : Type u} (d : Layout I) where
  /-- Included coordinates. -/
  region : Set I
  /-- Closure under dependencies. -/
  down : ∀ {i}, i ∈ region → d.past i ⊆ region

variable {I : Type u} {L : Type v} {d : Layout I}

instance : SetLike (Window d) I where
  coe := Window.region
  coe_injective := by rintro ⟨_, _⟩ ⟨_, _⟩ h; cases h; rfl

instance : PartialOrder (Window d) := .ofSetLike (Window d)

instance : Top (Window d) := ⟨⟨Set.univ, fun _ => Set.subset_univ _⟩⟩
instance : Bot (Window d) := ⟨⟨∅, fun h => False.elim h⟩⟩

instance : BoundedOrder (Window d) where
  le_top _ _ _ := trivial
  bot_le _ _ h := False.elim h

instance : Lattice (Window d) where
  sup s t := ⟨s.region ∪ t.region, fun hi _ hj =>
    Or.imp (fun h => s.down h hj) (fun h => t.down h hj) hi⟩
  inf s t := ⟨s.region ∩ t.region, fun hi _ hj => ⟨s.down hi.1 hj, t.down hi.2 hj⟩⟩
  le_sup_left _ _ _ := Or.inl
  le_sup_right _ _ _ := Or.inr
  sup_le _ _ _ h k _ h' := Or.elim h' (fun h' => h h') (fun k' => k k')
  inf_le_left _ _ _ h := h.1
  inf_le_right _ _ _ h := h.2
  le_inf _ _ _ h k _ hi := ⟨h hi, k hi⟩

/-- The window determining the order at a given coordinate. -/
def Layout.before (d : Layout I) (i : I) : Window d := ⟨d.past i, d.down⟩

/-- The dependencies and the given coordinate itself. -/
def Layout.through (d : Layout I) (i : I) : Window d :=
  ⟨insert i (d.past i), by
    rintro j (rfl | hj)
    · exact Set.subset_insert _ _
    · exact (d.down hj).trans (Set.subset_insert _ _)⟩

theorem Layout.not_before (d : Layout I) (i : I) : i ∉ d.before i :=
  d.wf.irrefl.irrefl i

theorem Layout.before_le (d : Layout I) (i : I) : d.before i ≤ d.through i :=
  Set.subset_insert _ _

theorem Window.before_le {s : Window d} {i : I} (hi : i ∈ s) : d.before i ≤ s :=
  s.down hi

theorem Window.through_le {s : Window d} {i : I} (hi : i ∈ s) : d.through i ≤ s :=
  Set.insert_subset hi (s.down hi)

@[simp]
theorem Window.mem_sup {s t : Window d} {i : I} : i ∈ s ⊔ t ↔ i ∈ s ∨ i ∈ t := Iff.rfl

@[simp]
theorem Window.mem_inf {s t : Window d} {i : I} : i ∈ s ⊓ t ↔ i ∈ s ∧ i ∈ t := Iff.rfl

/-- A ground finite assignment. The label zero imposes no constraint. -/
@[ext]
structure Assignment (I : Type u) (L : Type v) [Zero L] where
  /-- The label at each stage. -/
  val : I → L
  /-- Finite support. -/
  finite : {i | val i ≠ 0}.Finite

namespace Assignment

variable [Zero L]

instance : CoeFun (Assignment I L) fun _ => I → L := ⟨val⟩

instance : Zero (Assignment I L) :=
  ⟨⟨fun _ => 0, Set.finite_empty.subset fun _ h => (h rfl).elim⟩⟩

instance : Inhabited (Assignment I L) := ⟨0⟩

@[simp]
theorem zero_apply (i : I) : (0 : Assignment I L) i = 0 := rfl

/-- The genuinely occupied positions. -/
def supp (p : Assignment I L) : Set I := {i | p i ≠ 0}

theorem supp_finite (p : Assignment I L) : p.supp.Finite := p.finite

open Classical in
/-- Use p on the designated region and q outside. -/
def splice (s : Set I) (p q : Assignment I L) : Assignment I L where
  val i := if i ∈ s then p i else q i
  finite := (p.finite.union q.finite).subset fun i h => by
    by_cases hi : i ∈ s
    · exact Or.inl (by simpa only [Set.mem_ofPred_eq, ite_eq_left hi] using h)
    · exact Or.inr (by simpa only [Set.mem_ofPred_eq, ite_eq_right hi] using h)

theorem splice_in {s : Set I} {i : I} (p q : Assignment I L) (hi : i ∈ s) :
    splice s p q i = p i := ite_eq_left hi

theorem splice_out {s : Set I} {i : I} (p q : Assignment I L) (hi : i ∉ s) :
    splice s p q i = q i := ite_eq_right hi

open Classical in
/-- Replace one label. -/
def put (p : Assignment I L) (i : I) (a : L) : Assignment I L where
  val j := if j = i then a else p j
  finite := (p.finite.insert i).subset fun j h => by
    by_cases hj : j = i
    · exact Or.inl hj
    · exact Or.inr (by simpa only [Set.mem_ofPred_eq, ite_eq_right hj] using h)

@[simp]
theorem put_at (p : Assignment I L) (i : I) (a : L) : p.put i a i = a := ite_eq_left rfl

theorem put_of_ne (p : Assignment I L) {i j : I} (h : j ≠ i) (a : L) :
    p.put i a j = p j := ite_eq_right h

/-- The restriction obtained by forgetting all other coordinates. -/
def keep (p : Assignment I L) (s : Set I) := splice s p 0

theorem keep_in (p : Assignment I L) {s : Set I} {i : I} (hi : i ∈ s) : p.keep s i = p i :=
  splice_in p _ hi

theorem keep_out (p : Assignment I L) {s : Set I} {i : I} (hi : i ∉ s) : p.keep s i = 0 :=
  splice_out p _ hi

end Assignment

/-- An order specified by Boolean values. There is a weakest label 0. -/
structure Step (L : Type v) [Zero L] (B : Type*) [BooleanAlgebra B] where
  /-- Boolean value of "a is stronger than b". -/
  rel : L → L → B
  /-- A label always extends itself. -/
  refl : ∀ a, rel a a = ⊤
  /-- Comparisons compose. -/
  trans : ∀ a b c, rel a b ⊓ rel b c ≤ rel a c
  /-- The weakest condition. -/
  weakest : ∀ a, rel a 0 = ⊤

end TopologyByExample.Forcing.Preparation
