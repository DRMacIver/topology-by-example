/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.TypeStar

/-!
# Finite sets incident to isolated vertices

A face is a nonempty finite set of vertices of an allowed size or shape.
Give its point the least neighbourhood containing itself and its vertices.
In this topology every dense subset is open and the face points form a
closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteIncidence
/-- Nonempty finite sets of vertices satisfying a specified condition. -/
abbrev Face {X : Type*} (P : Finset X → Prop) := {s : Finset X // s.Nonempty ∧ P s}

/-- A vertex and a face are different kinds of points, even for singleton faces. -/
inductive Point (X : Type*) (P : Finset X → Prop)
  /-- An isolated point. -/
  | vertex (x : X)
  /-- A point below all the vertices of an allowed face. -/
  | face (s : Face P)

open Point

variable {X : Type*} {P : Finset X → Prop}

instance [Nontrivial X] : Nontrivial (Point X P) := by
  obtain ⟨x, y, h⟩ := exists_pair_ne X
  exact ⟨_, _, fun e : (vertex x : Point X P) = vertex y ↦ h (vertex.inj e)⟩

instance [Finite X] : Finite (Point X P) :=
  Finite.of_surjective (Sum.elim vertex face : X ⊕ Face P → Point X P) (by
    rintro (x | s)
    · exact ⟨Sum.inl x, rfl⟩
    exact ⟨Sum.inr s, rfl⟩)

/-- Strict comparisons are incidences between a face and a vertex. -/
def incident : Point X P → Point X P → Prop
  | face s, vertex x => x ∈ s.val
  | _, _ => False

instance : PartialOrder (Point X P) where
  le x y := x = y ∨ incident x y
  le_refl _ := Or.inl rfl
  le_trans x y z := by
    rintro (rfl | h) (rfl | k)
    · exact Or.inl rfl
    · exact Or.inr k
    · exact Or.inr h
    cases x <;> cases y <;> cases z <;> simp [incident] at h k
  le_antisymm x y := by
    rintro (h | h) (k | k)
    · exact h
    · exact h
    · exact k.symm
    cases x <;> cases y <;> simp [incident] at h k

instance : TopologicalSpace (Point X P) := Topology.upperSet _

instance : Topology.IsUpperSet (Point X P) := ⟨rfl⟩

/-- Each vertex is isolated. -/
theorem open_vertex (x : X) : IsOpen ({vertex x} : Set (Point X P)) := by
  refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  rintro a b (rfl | h) rfl
  · exact rfl
  cases b <;> contradiction

/-- A face lies only above itself. -/
theorem eq_of_le_face {s : Face P} {a : Point X P} (h : a ≤ face s) : a = face s := by
  rcases h with rfl | h
  · rfl
  cases a <;> contradiction

/-- Each face determines a finite open neighbourhood. -/
theorem above_face (s : Face P) :
    Ici (face s : Point X P) = insert (face s) (vertex '' (s.val : Set X)) := by
  ext a
  constructor
  · rintro (rfl | h)
    · exact Or.inl rfl
    cases a with
    | vertex x => exact Or.inr ⟨x, h, rfl⟩
    | face => contradiction
  rintro (rfl | ⟨x, hx, rfl⟩)
  · exact Or.inl rfl
  exact Or.inr hx

/-- All principal upper sets are finite. -/
theorem finite_above (a : Point X P) : (Ici a).Finite := by
  cases a with
  | vertex x =>
    exact (finite_singleton (vertex x)).subset fun b h ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (open_vertex x) h rfl
  | face s =>
    rw [above_face]
    exact (s.val.finite_toSet.image vertex).insert _

instance : LocallyFiniteSpace (Point X P) := ⟨fun a ↦ ⟨Ici a, by
  rw [Topology.IsUpperSet.nhds_eq_principal_Ici, mem_principal], finite_above a⟩⟩

/-- A dense set must contain all vertices. -/
theorem vertex_mem {A : Set (Point X P)} (ha : Dense A) (x : X) : vertex x ∈ A := by
  obtain ⟨a, h, h'⟩ := ha.inter_open_nonempty _ (open_vertex x) (singleton_nonempty _)
  exact (mem_singleton_iff.mp h) ▸ h'

/-- Containing all vertices makes a dense set open. -/
theorem submaximal : SubmaximalSpace (Point X P) := by
  intro A ha
  refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  rintro a b (rfl | h) h'
  · exact h'
  cases b with
  | vertex x => exact vertex_mem ha x
  | face => cases a <;> contradiction

/-- All sets of face points are closed. -/
theorem closed_faces {A : Set (Point X P)} (h : A ⊆ range face) : IsClosed A := by
  refine Topology.IsUpperSet.isClosed_iff_isLower.mpr fun a b hba ha ↦ ?_
  obtain ⟨s, rfl⟩ := h ha
  rwa [eq_of_le_face hba]

/-- Face points form a closed discrete subspace. -/
theorem closed_discrete_faces :
    IsClosed (range (face : Face P → Point X P)) ∧ IsDiscrete (range (face : Face P → Point X P)) :=
  ⟨closed_faces Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr fun A h ↦
    ⟨A, closed_faces h, inter_eq_self_of_subset_left h⟩⟩

/-- Every nonempty open set contains a vertex. -/
theorem exists_vertex {U : Set (Point X P)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x, vertex x ∈ U := by
  obtain ⟨a, ha⟩ := hn
  cases a with
  | vertex x => exact ⟨x, ha⟩
  | face s =>
    obtain ⟨x, hx⟩ := s.property.1
    exact ⟨x, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho
      (show face s ≤ vertex x from Or.inr hx) ha⟩

/-- Every face containing a given vertex lies in its closure. -/
theorem mem_closure_of_incident {s : Face P} {x : X} (hx : x ∈ s.val)
    {U : Set (Point X P)} (hu : vertex x ∈ U) : face s ∈ closure U :=
  Topology.IsUpperSet.isClosed_iff_isLower.mp isClosed_closure
    (show face s ≤ vertex x from Or.inr hx) (subset_closure hu)

end TopologyByExample.FiniteIncidence
