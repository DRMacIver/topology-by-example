/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# Regression tests for compositional definability

Separate parameter assignments may occur under binders, in either order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable (P Q : M.Domain → Prop) (R : M.Domain → M.Domain → Prop)
variable (f g : M.Domain → M.Domain) (a b : M.Domain)

example (h : M.ClassDef P) : M.ClassDef fun x => P x := by set_definable

example (h : M.RelDef R) : M.ClassDef fun x => ∀ y ∈ a, R x y → R b x := by set_definable

example (h : M.ClassDef P) (k : M.ClassDef Q) (r : M.RelDef R) :
    M.RelDef fun x y => R x y ∧ (∀ u ∈ x, P u → ∃ z, Q z ∧ R z b) := by set_definable

example (h : M.MapDef f) : M.RelDef fun x y => y = f x := by set_definable

example (h : M.MapDef f) (k : M.MapDef g) :
    M.MapDef (fun x => g (f x)) := by set_definable

example (h : M.MapDef f) (r : M.RelDef R) (p : M.ClassDef P) :
    M.ClassDef fun x => ∃ y ∈ f x, R (f y) a ∧ P (f (f y)) := by set_definable

example [M.Has .separation] [M.Has .extensionality] (r : M.RelDef R) :
    M.MapDef (fun i => M.cut a (fun x => R i x)) := by set_definable

example (r : M.RelDef R) : M.RelDef fun i x => ∃ y ∈ i, R x y := by
  set_definable

example (_P : M.Domain → Prop) : True := by
  fail_if_success have : M.ClassDef _P := by set_definable
  exact trivial

end TopologyByExample.Forcing.MembershipModel
