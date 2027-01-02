/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Compile
public import TopologyByExample.Forcing.Logic.Sizes

/-!
# Primitives for arbitrary membership structures

The same formulas serve as the size and function tests for topology
and for the axiom profiles. The last three lemmas expose the axioms
needed to use ordered pairs and definable functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable (M : MembershipModel.{u})

/-- A coded ordered pair occurs in a graph. -/
def Edge (g x y : M.Domain) : Prop := M.eval (edge 0 1 2) (cons g (cons x fun _ => y))

/-- The edge relation of a graph in the membership language. -/
abbrev Edge.formula := ZFFormula.edge

theorem Edge.eval_formula (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i j k) ρ ↔ M.Edge (ρ i) (ρ j) (ρ k) := Iff.rfl

/-- A graph with domain a and range contained in b. -/
def Maps (a b g : M.Domain) : Prop := M.eval (isFunc 0 1 2) (cons a (cons b fun _ => g))

/-- The graph of a total function with specified domain and target. -/
abbrev Maps.formula := ZFFormula.isFunc

theorem Maps.eval_formula (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i j k) ρ ↔ M.Maps (ρ i) (ρ j) (ρ k) := Iff.rfl

/-- There is an injection in the structure. -/
def BoundedBy (a b : M.Domain) : Prop := M.eval (embedsIn 0 1) (cons a fun _ => b)

/-- The first-order test for the existence of an injection. -/
abbrev BoundedBy.formula := ZFFormula.embedsIn

theorem BoundedBy.eval_formula (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i j) ρ ↔ M.BoundedBy (ρ i) (ρ j) := Iff.rfl

/-- The equation specifying the union of a set. -/
abbrev UnionOf.formula := ZFFormula.unionOf

theorem UnionOf.eval_formula (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i j) ρ ↔ M.UnionOf (ρ i) (ρ j) := M.eval_unionOf _ _ _

section

variable {M}

theorem Edge.mono {R S i x : M.Domain} (h : M.Edge R i x) (hs : R ⊆ S) : M.Edge S i x := by
  simp only [Edge, edge, eval_bex, cons_zero] at h ⊢
  obtain ⟨p, hp, he⟩ := h
  exact ⟨p, hs _ hp, he⟩

variable [M.Has .extensionality] [M.Has .pairing]

theorem edge_iff {g x y : M.Domain} : M.Edge g x y ↔ M.pair x y ∈ g :=
  eval_edge 0 1 2 (cons g (cons x fun _ => y))

theorem maps_iff {a b g : M.Domain} : M.Maps a b g ↔ M.Graph a b g :=
  eval_isFunc 0 1 2 (cons a (cons b fun _ => g))

theorem boundedBy_iff [M.Has .union] [M.Has .powerset] [M.Has .separation]
    {a b : M.Domain} : M.BoundedBy a b ↔ M.Embeds a b :=
  eval_embedsIn 0 1 (cons a fun _ => b)

end

end TopologyByExample.Forcing.MembershipModel
