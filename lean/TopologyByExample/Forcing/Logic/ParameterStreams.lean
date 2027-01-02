/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Fragments

/-!
# Composing first-order predicates with independent parameters

An abstract definable relation may use any number of parameters from
the model. Interleave their assignments in one tail. The compiler can
then substitute such relations under binders without inspecting the
formulas or requiring them to be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Parameters

/-- Slot n in the k-th parameter assignment. -/
def atIndex : Nat → Nat → Nat
  | 0, n => 2 * n
  | k + 1, n => 2 * atIndex k n + 1

/-- Store two assignments in alternate positions. -/
def merge {α : Type u} (σ τ : Nat → α) (n : Nat) : α :=
  if n % 2 = 0 then σ (n / 2) else τ (n / 2)

theorem first {α : Type u} (σ τ : Nat → α) (n : Nat) :
    merge σ τ (atIndex 0 n) = σ n := by
  rw [atIndex, merge]
  split
  · rw [show 2 * n / 2 = n by omega]
  · omega

theorem rest {α : Type u} (σ τ : Nat → α) (k n : Nat) :
    merge σ τ (atIndex (k + 1) n) = τ (atIndex k n) := by
  rw [atIndex, merge]
  split
  · omega
  · rw [show (2 * atIndex k n + 1) / 2 = atIndex k n by omega]

end Parameters

open Parameters

variable {P : M.Domain → Prop} {R : M.Domain → M.Domain → Prop}

/-- Parameter assignment of the chosen definition of a unary predicate. -/
def ClassDef.params (h : M.ClassDef P) : Nat → M.Domain :=
  Classical.choose (Classical.choose_spec h.formula)

/-- Parameter assignment of the chosen definition of a binary relation. -/
def RelDef.params (h : M.RelDef R) : Nat → M.Domain :=
  Classical.choose (Classical.choose_spec h.formula)

/-- Reindex the formula without looking at its syntax. -/
def ClassDef.instantiate (h : M.ClassDef P) (i k offset : Nat) : ZFFormula :=
  (Classical.choose h.formula).reindex fun
    | 0 => i
    | n + 1 => atIndex k n + offset

/-- Apply the relation to two indices and shift its parameter stream. -/
def RelDef.instantiate (h : M.RelDef R) (i j k offset : Nat) : ZFFormula :=
  (Classical.choose h.formula).reindex fun
    | 0 => i
    | 1 => j
    | n + 2 => atIndex k n + offset

theorem ClassDef.eval_instantiate (h : M.ClassDef P) (i k offset : Nat) (ρ : Nat → M.Domain)
    (he : ∀ n, ρ (atIndex k n + offset) = h.params n) :
    M.eval (h.instantiate i k offset) ρ ↔ P (ρ i) := by
  rw [instantiate, eval_reindex]
  refine Iff.trans (M.eval_congr ?_)
    (Classical.choose_spec (Classical.choose_spec h.formula) (ρ i))
  rintro (_ | n) _
  · rfl
  · exact he n

theorem RelDef.eval_instantiate (h : M.RelDef R) (i j k offset : Nat) (ρ : Nat → M.Domain)
    (he : ∀ n, ρ (atIndex k n + offset) = h.params n) :
    M.eval (h.instantiate i j k offset) ρ ↔ R (ρ i) (ρ j) := by
  rw [instantiate, eval_reindex]
  refine Iff.trans (M.eval_congr ?_)
    (Classical.choose_spec (Classical.choose_spec h.formula) (ρ i) (ρ j))
  rintro (_ | _ | n) _
  · rfl
  · rfl
  · exact he n

/-- Application of an abstract operation with a definable graph. -/
def MapGraph (M : MembershipModel.{u}) (f : M.Domain → M.Domain) (x y : M.Domain) : Prop :=
  y = f x

theorem MapGraph.graph_iff {f : M.Domain → M.Domain} {x y : M.Domain} :
    M.MapGraph f x y ↔ y = f x := Iff.rfl

theorem MapDef.relation {f : M.Domain → M.Domain} (h : M.MapDef f) :
    M.RelDef (M.MapGraph f) :=
  RelDef.congr h fun _ _ => eq_comm

end TopologyByExample.Forcing.MembershipModel
