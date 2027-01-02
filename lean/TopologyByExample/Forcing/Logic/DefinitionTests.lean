/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetDefinable
public import TopologyByExample.Forcing.Logic.Alpha
public import TopologyByExample.Forcing.Logic.Reinterpret

/-!
# Definability examples and regressions

The negative examples distinguish a genuine parameter from a bound
variable or an arbitrary external predicate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

open Topology

variable (a b f : M.Domain)

example : M.ClassDef fun x => x ∈ a := by set_definable

example : M.RelDef fun x y => x = y := by set_definable

example : M.RelDef fun x y => y ⊆ b ∧ ∀ z, z ∈ y ↔ z ∈ b ∧ M.Edge f x z := by
  set_definable

example : M.ClassDef fun x => ∀ i ∈ b, At M f i fun U => x ∈ U := by
  set_definable unfolding At

example : M.RelDef fun x y => ∀ z ∈ a, x ∈ y ↔
    ∃ A, A ⊆ b ∧ ∀ i ∈ A, M.Edge f z i → i ≠ x := by
  set_definable

example : M.ClassDef (ConvergingSet M a b f) := by set_definable

example (g : M.Domain → M.Domain) : M.ClassDef fun x => x ∈ g b := by set_definable

example (g : M.Domain → M.Domain) (h : M.ClassDef fun x => g x ∈ a) :
    M.ClassDef fun x => g x ∈ a := by
  fail_if_success set_definable
  exact h

example (P : M.Domain → Prop) (h : M.ClassDef P) : M.ClassDef P := by
  set_definable

example (P Q : M.Domain → Prop) (h : M.ClassDef P) (k : ∀ x, Q x ↔ P x) : M.ClassDef Q := by
  fail_if_success set_definable
  exact h.congr fun x => (k x).symm

example (R : M.Domain → M.Domain → Prop) (h : M.ClassDef fun x => R x a) :
    M.ClassDef fun x => (M.withRelation R).mem x a := by
  fail_if_success set_definable
  exact h

example (g : Nat → M.Domain) (h : M.ClassDef fun x => ∃ n, g n = x) :
    M.ClassDef fun x => ∃ n, g n = x := by
  fail_if_success set_definable
  exact h

end TopologyByExample.Forcing.MembershipModel
