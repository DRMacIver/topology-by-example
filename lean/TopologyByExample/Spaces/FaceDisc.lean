/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fin.Basic

/-!
# The face space of a disc attached along two circuits

Start with a bouquet of two triangles and attach a disc along two turns of
the first circuit followed by a reverse turn of the second. Triangulate using
a ring of nine new vertices and a centre. The points of the space are the
nonempty faces, with upper sets open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FaceDisc

/-- Vertex 0 is the common vertex of two circuits on 0,1,2 and 0,3,4.
Vertices 5 to 13 form the inner ring, and 14 is the centre. -/
abbrev V := Fin 15

/-- Boundary vertex labels on the nine-sided polygon. -/
def x (i : Fin 9) : V :=
  match i.val with
  | 1 | 4 => 1
  | 2 | 5 => 2
  | 7 => 3
  | 8 => 4
  | _ => 0

/-- The inner ring in cyclic order. -/
def w (i : Fin 9) : V := ⟨i.val + 5, by omega⟩

/-- Oriented triangles of the strip and the inner cone. -/
def tri (t : Fin 27) : V × V × V :=
  let i : Fin 9 := ⟨t.val % 9, Nat.mod_lt _ (by decide)⟩
  if t.val < 9 then (x i, x (i + 1), w i)
  else if t.val < 18 then (x (i + 1), w (i + 1), w i)
  else (14, w i, w (i + 1))

/-- The vertices of one of the 27 triangles. -/
def triangle (t : Fin 27) : Finset V := {(tri t).1, (tri t).2.1, (tri t).2.2}

/-- Nonempty faces of the triangulation. -/
def Face (s : Finset V) : Prop := s.Nonempty ∧ ∃ t, s ⊆ triangle t

instance (s : Finset V) : Decidable (Face s) := by unfold Face; infer_instance

/-- The face poset with upper sets open. -/
@[ext] structure Space where
  /-- The underlying vertices. -/
  val : Finset V
  /-- These vertices span a nonempty face. -/
  property : Face val

instance : PartialOrder Space := PartialOrder.lift Space.val (fun _ _ h ↦ Space.ext h)

instance : Finite Space := Finite.of_injective Space.val (fun _ _ h ↦ Space.ext h)

instance : TopologicalSpace Space := Topology.upperSet Space

instance : Topology.IsUpperSet Space := ⟨rfl⟩

/-- The order on the face space is inclusion of vertex sets. -/
theorem le_iff {a b : Space} : a ≤ b ↔ a.val ⊆ b.val := Iff.rfl

/-- Each triangle in the list is a face. -/
theorem triangle_face (t : Fin 27) : Face (triangle t) :=
  ⟨⟨_, Finset.mem_insert_self _ _⟩, t, Finset.Subset.refl _⟩

/-- Each vertex occurs in the triangulation. -/
theorem singleton_face : ∀ v : V, Face {v} := by decide

/-- The point represented by a singleton. -/
def vertex (v : V) : Space := ⟨{v}, singleton_face v⟩

instance : Nonempty Space := ⟨vertex 0⟩

/-- A vertex belongs to a face precisely when its singleton lies below that face. -/
@[simp] theorem vertex_le {v : V} {s : Space} : vertex v ≤ s ↔ v ∈ s.val :=
  Finset.singleton_subset_iff

/-- One orientation of each edge carries the difference of vertex potentials. -/
def half (a b : V) : ℤ :=
  if b = 0 then (if a = 2 then 1 else if a = 4 then -2 else 0)
  else if a.val ≥ 5 then 0
  else if b = 7 then (if a = 0 then -1 else 0)
  else if b = 8 ∨ b = 9 then -1
  else if b = 10 then (if a = 0 then -2 else -1)
  else if b = 11 ∨ b = 12 then -2
  else if b = 13 then (if a = 0 then 0 else -2)
  else 0

/-- Integral edge cocycle with period one on the circuit 0,1,2,0 and period
two on 0,4,3,0. It comes from potentials 0,0,0,1,1,1,2,2,2,0 along the
boundary of the disc before identification and zero at the interior vertices. -/
def φ (a b : V) : ℤ := half a b - half b a

/-- Reversing an edge negates its value. -/
theorem φ_antisymm (a b : V) : φ a b = -φ b a := (neg_sub _ _).symm

/-- The oriented sum of the cocycle is zero on every triangle or degenerate triangle. -/
theorem φ_triangle {a b c : V} (h : Face {a, b, c}) :
    φ a b + φ b c + φ c a = 0 := by
  have hφ : ∀ t, φ (tri t).1 (tri t).2.1 + φ (tri t).2.1 (tri t).2.2 +
      φ (tri t).2.2 (tri t).1 = 0 := by decide
  obtain ⟨-, t, ht⟩ := h
  specialize hφ t
  generalize he : tri t = u at hφ
  unfold triangle at ht
  rw [he] at ht
  obtain ⟨p, q, r⟩ := u
  change φ p q + φ q r + φ r p = 0 at hφ
  simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff, Finset.mem_insert,
    Finset.mem_singleton] at ht
  rcases ht with ⟨(rfl | rfl | rfl), (rfl | rfl | rfl), (rfl | rfl | rfl)⟩ <;>
    unfold φ at * <;> omega

end TopologyByExample.FaceDisc
