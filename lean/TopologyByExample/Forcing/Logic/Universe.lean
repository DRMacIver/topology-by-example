/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Twist

/-!
# A universe of small well-founded trees

Quotient trees by equality of their sets of children. The resulting
membership model is full and well founded. Together with the relabelling
construction this supplies actual models for testing the calculus. Only
Lean's built-in types, propositions and quotients are used here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

namespace Trees

/-- A tree whose immediate subtrees are indexed by a small type. -/
inductive Tree : Type (u + 1)
  | node (I : Type u) (f : I → Tree)

/-- Two trees have the same elements up to this same equivalence. -/
def Bisim : Tree.{u} → Tree.{u} → Prop
  | .node _ f, .node _ g =>
    (∀ i, ∃ j, Bisim (f i) (g j)) ∧ (∀ j, ∃ i, Bisim (f i) (g j))

theorem Bisim.refl (x : Tree.{u}) : Bisim x x := by
  induction x with
  | node I f ih => exact ⟨fun i => ⟨i, ih i⟩, fun i => ⟨i, ih i⟩⟩

theorem Bisim.symm {x y : Tree.{u}} (h : Bisim x y) : Bisim y x := by
  induction x generalizing y with
  | node I f ih =>
    cases y with
    | node J g =>
      rw [Bisim] at h ⊢
      exact ⟨fun j => let ⟨i, hi⟩ := h.2 j
                      ⟨i, ih i hi⟩,
             fun i => let ⟨j, hj⟩ := h.1 i
                      ⟨j, ih i hj⟩⟩

theorem Bisim.trans {x y z : Tree.{u}} (h : Bisim x y) (k : Bisim y z) : Bisim x z := by
  induction x generalizing y z with
  | node I f ih =>
    cases y with
    | node J g =>
      cases z with
      | node K d =>
        rw [Bisim] at h k ⊢
        constructor
        · intro i
          obtain ⟨j, hj⟩ := h.1 i
          obtain ⟨l, hl⟩ := k.1 j
          exact ⟨l, ih i hj hl⟩
        · intro l
          obtain ⟨j, hj⟩ := k.2 l
          obtain ⟨i, hi⟩ := h.2 j
          exact ⟨i, ih i hi hj⟩

instance : Setoid Tree.{u} where
  r := Bisim
  iseqv := ⟨Bisim.refl, Bisim.symm, Bisim.trans⟩

/-- An extensional set represented by a tree. -/
abbrev Code := Quotient (inferInstance : Setoid Tree.{u})

/-- A representative with a given child. -/
def hasChild (x : Code.{u}) : Tree.{u} → Prop
  | .node _ f => ∃ i, ((Quotient.mk _ (f i)) : Code) = x

/-- Membership is equality with a child, independent of the representative. -/
def mem (x : Code.{u}) : Code.{u} → Prop :=
  Quotient.lift (hasChild x) fun a b h => by
    cases a with
    | node I f =>
      cases b with
      | node J g =>
        change Bisim _ _ at h
        rw [Bisim] at h
        apply propext
        constructor
        · rintro ⟨i, rfl⟩
          obtain ⟨j, hj⟩ := h.1 i
          exact ⟨j, (Quotient.sound hj).symm⟩
        · rintro ⟨j, rfl⟩
          obtain ⟨i, hi⟩ := h.2 j
          exact ⟨i, Quotient.sound hi⟩

theorem ext {x y : Code.{u}} (h : ∀ z, mem z x ↔ mem z y) : x = y := by
  induction x using Quotient.inductionOn with
  | _ a =>
    induction y using Quotient.inductionOn with
    | _ b =>
      cases a with
      | node I f =>
        cases b with
        | node J g =>
          apply Quotient.sound
          change Bisim _ _
          rw [Bisim]
          constructor
          · intro i
            obtain ⟨j, hj⟩ := (h (Quotient.mk _ (f i))).mp ⟨i, rfl⟩
            exact ⟨j, Quotient.exact hj.symm⟩
          · intro j
            obtain ⟨i, hi⟩ := (h (Quotient.mk _ (g j))).mpr ⟨j, rfl⟩
            exact ⟨i, Quotient.exact hi⟩

theorem wf : WellFounded (mem.{u}) := by
  apply WellFounded.intro
  intro x
  induction x using Quotient.inductionOn with
  | _ a =>
    induction a with
    | node I f ih =>
      apply Acc.intro
      rintro y ⟨i, rfl⟩
      exact ih i

end Trees

open Trees

/-- The well-founded model of all small sets. -/
def iterative : MembershipModel.{u + 1} where
  Domain := Code.{u}
  mem := Trees.mem
  nonempty := ⟨(Quotient.mk _ (Tree.node PEmpty (fun i => i.elim)))⟩

instance iterative_full : Full iterative.{u} where
  ext := Trees.ext
  small x := by
    induction x using Quotient.inductionOn with
    | _ t =>
      cases t with
      | node I f => exact ⟨⟨I, fun i => (Quotient.mk _ (f i)), fun _ => Iff.rfl⟩⟩
  ranges := by
    intro I f
    let t (i : I) := Classical.choose (Quotient.exists_rep (f i))
    refine ⟨(Quotient.mk _ (Tree.node I t)), fun x => ?_⟩
    refine exists_congr fun i => ?_
    have he : ((Quotient.mk _ (t i)) : Code) = f i :=
      Classical.choose_spec (Quotient.exists_rep (f i))
    exact iff_of_eq (congrArg (· = x) he)

/-- Even with choice functions and Collection, the remaining axioms decide
neither Foundation nor its negation in this calculus. -/
theorem independent_foundation :
    ¬ Provable testTheory.theory zfcFoundation ∧
      ¬ Provable testTheory.theory (.not zfcFoundation) :=
  foundation_independent iterative.{0} Trees.wf

/-- The nonregular witness also has a concrete large domain. -/
theorem model_with_self_singleton :
    ∃ M : MembershipModel.{u + 1}, M.Models testTheory.theory ∧ ¬ M.Holds zfcFoundation ∧
      ∃ x, ∀ y, M.mem y x ↔ y = x :=
  exists_nonregular iterative.{u}

end TopologyByExample.Forcing.MembershipModel
