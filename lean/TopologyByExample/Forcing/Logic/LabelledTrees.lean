/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.GraphRecursion

/-!
# Extensional names built from small labelled trees

An immediate entry is a pair consisting of a child and a
condition. Quotienting removes order and multiplicity of entries.
This equality of names is intentionally finer than forcing equality.
In particular an automorphism may permute the children of a name
without changing the name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

variable {P : ForcingOrder.{u}}

/-- An unquotiented set name. Each node has a small family of children. -/
inductive Tree (P : ForcingOrder.{u}) : Type (u + 1)
  | node (I : Type u) (child : I → Tree P) (label : I → P.Condition)

namespace Tree

/-- Bisimulation preserving the actual labels. -/
def Same : P.Tree → P.Tree → Prop
  | .node _ f s, .node _ g t =>
    (∀ i, ∃ j, s i = t j ∧ Same (f i) (g j)) ∧
    (∀ j, ∃ i, s i = t j ∧ Same (f i) (g j))

theorem Same.refl (x : P.Tree) : x.Same x := by
  induction x with
  | node I f s ih => exact ⟨fun i => ⟨i, rfl, ih i⟩, fun i => ⟨i, rfl, ih i⟩⟩

theorem Same.symm {x y : P.Tree} (h : x.Same y) : y.Same x := by
  induction x generalizing y with
  | node I f s ih =>
    cases y with
    | node J g t =>
      rw [Same] at h ⊢
      constructor
      · intro j
        obtain ⟨i, he, hk⟩ := h.2 j
        exact ⟨i, he.symm, ih i hk⟩
      intro i
      obtain ⟨j, he, hk⟩ := h.1 i
      exact ⟨j, he.symm, ih i hk⟩

theorem Same.trans {x y z : P.Tree} (h : x.Same y) (k : y.Same z) : x.Same z := by
  induction x generalizing y z with
  | node I f s ih =>
    cases y with
    | node J g t =>
      cases z with
      | node K d u =>
        rw [Same] at h k ⊢
        constructor
        · intro i
          obtain ⟨j, hs, he⟩ := h.1 i
          obtain ⟨l, ht, hk⟩ := k.1 j
          exact ⟨l, hs.trans ht, ih i he hk⟩
        intro l
        obtain ⟨j, ht, hk⟩ := k.2 l
        obtain ⟨i, hs, he⟩ := h.2 j
        exact ⟨i, hs.trans ht, ih i he hk⟩

instance : Setoid P.Tree where
  r := Same
  iseqv := ⟨Same.refl, Same.symm, Same.trans⟩

end Tree

/-- A well-founded extensional name. -/
abbrev Name (P : ForcingOrder.{u}) := Quotient (inferInstance : Setoid P.Tree)

/-- Pass from a syntax tree to its extensional name. -/
def Tree.toName (x : P.Tree) : P.Name := Quotient.mk _ x

/-- An entry in a raw tree, comparing children extensionally. -/
def Tree.has (a : P.Name) (p : P.Condition) : P.Tree → Prop
  | .node _ f s => ∃ i, (f i).toName = a ∧ s i = p

/-- Literal occurrence of a labelled pair in a name. -/
def edge (P : ForcingOrder.{u}) (x a : P.Name) (p : P.Condition) : Prop :=
  Quotient.lift (Tree.has a p) (by
    intro r t h
    cases r with
    | node I f s =>
      cases t with
      | node J g u =>
        change Tree.Same _ _ at h
        rw [Tree.Same] at h
        apply propext
        constructor
        · rintro ⟨i, rfl, rfl⟩
          obtain ⟨j, he, hj⟩ := h.1 i
          exact ⟨j, Quotient.sound hj.symm, he.symm⟩
        rintro ⟨j, rfl, rfl⟩
        obtain ⟨i, he, hi⟩ := h.2 j
        exact ⟨i, Quotient.sound hi, he⟩) x

/-- The graph used for forcing equality and membership. -/
abbrev nameGraph (P : ForcingOrder.{u}) : NameGraph P := ⟨P.Name, P.edge⟩

theorem name_ext {x y : P.Name} (h : ∀ a p, P.edge x a p ↔ P.edge y a p) : x = y := by
  induction x using Quotient.inductionOn with
  | _ r =>
    induction y using Quotient.inductionOn with
    | _ t =>
      cases r with
      | node I f s =>
        cases t with
        | node J g u =>
          apply Quotient.sound
          change Tree.Same _ _
          rw [Tree.Same]
          constructor
          · intro i
            obtain ⟨j, hj, he⟩ := (h (f i).toName (s i)).mp ⟨i, rfl, rfl⟩
            exact ⟨j, he.symm, Quotient.exact hj.symm⟩
          intro j
          obtain ⟨i, hi, he⟩ := (h (g j).toName (u j)).mpr ⟨j, rfl, rfl⟩
          exact ⟨i, he, Quotient.exact hi⟩

theorem names_wf (P : ForcingOrder.{u}) : WellFounded P.nameGraph.Child := by
  apply WellFounded.intro
  intro x
  induction x using Quotient.inductionOn with
  | _ r =>
    induction r with
    | node I f s ih =>
      constructor
      rintro y ⟨p, i, rfl, rfl⟩
      exact ih i

end ForcingOrder

end TopologyByExample.Forcing
