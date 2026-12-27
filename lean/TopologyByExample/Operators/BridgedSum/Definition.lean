/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BridgedSum.ArbitraryWedge

/-!
# A bridge between two spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open Set Topology Function

universe u v

/-- The quotient of two spaces and the unit interval attaching 0 to
`x` and 1 to `y`. The endpoints need not be closed in the summands. -/
abbrev BridgeAt {X : Type u} {Y : Type v} (x : X) (y : Y) :=
  WedgeAt (WedgeAt X unitInterval x 0) Y (WedgeAt.inr 1) y

namespace BridgedSum

/-- A space with a chosen endpoint. -/
structure End where
  /-- The underlying space. -/
  carrier : Type u
  /-- Its topology. -/
  top : TopologicalSpace carrier
  /-- The attachment point. -/
  base : carrier

attribute [instance] End.top

open Classical in
/-- An empty summand contributes just its free endpoint. Otherwise attach
to an arbitrarily chosen point of the given space. -/
def endpoint (X : Type u) [t : TopologicalSpace X] : End.{u} :=
  if h : Nonempty X then ⟨X,t,choice h⟩ else ⟨PUnit.{u+1}, inferInstance, PUnit.unit⟩

end BridgedSum

/-- Join two spaces by a copy of the closed unit interval. Leave an end
free when the corresponding space is empty. -/
abbrev BridgedSum (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y] :=
  BridgeAt (BridgedSum.endpoint X).base (BridgedSum.endpoint Y).base

namespace BridgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y}

/-- Inclusion of the left summand. -/
def west (a : X) : BridgeAt x y := WedgeAt.inl (WedgeAt.inl a)

/-- Inclusion of the right summand. -/
def east (b : Y) : BridgeAt x y := WedgeAt.inr b

/-- The joining path. -/
def edge (t : unitInterval) : BridgeAt x y := WedgeAt.inl (WedgeAt.inr t)

omit [TopologicalSpace X] [TopologicalSpace Y] in
@[simp] theorem edge_zero : edge (x := x) (y := y) 0 = west x := by simp [edge, west]

omit [TopologicalSpace X] [TopologicalSpace Y] in
@[simp] theorem edge_one : edge (x := x) (y := y) 1 = east y := by simp [edge, east]

theorem embedding_edge : IsEmbedding (edge (x := x) (y := y)) :=
  WedgeAt.embedding_inl.comp WedgeAt.embedding_inr

theorem embedding_west : IsEmbedding (west (x := x) (y := y)) :=
  WedgeAt.embedding_inl.comp WedgeAt.embedding_inl

theorem embedding_east : IsEmbedding (east (x := x) (y := y)) := WedgeAt.embedding_inr

theorem isOpen_iff {S : Set (BridgeAt x y)} :
    IsOpen S ↔ IsOpen (west ⁻¹' S) ∧ IsOpen (edge ⁻¹' S) ∧ IsOpen (east ⁻¹' S) := by
  rw [WedgeAt.isOpen_iff, WedgeAt.isOpen_iff, and_assoc]
  exact Iff.rfl

end BridgeAt

end TopologyByExample
