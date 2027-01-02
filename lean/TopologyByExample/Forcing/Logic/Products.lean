/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetLanguage

/-!
# Ordered pairs and products in the membership language

A relation uses the same ordered pair code as the replacement and
function axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable (M : MembershipModel.{u})

/-- The internal ordered pair of x and y is p. -/
def Ordered (x y p : M.Domain) : Prop := M.eval (isPair 0 1 2) (cons x (cons y fun _ => p))

/-- The formula characterizing an ordered pair. -/
abbrev Ordered.formula := ZFFormula.isPair

theorem Ordered.eval_formula (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i j k) ρ ↔ M.Ordered (ρ i) (ρ j) (ρ k) := Iff.rfl

/-- p is an ordered pair with respective entries in X and Y. -/
def InProduct (X Y p : M.Domain) : Prop := ∃ x ∈ X, ∃ y ∈ Y, M.Ordered x y p

derive_membership InProduct

/-- P is the Cartesian product of X and Y. -/
def Product (X Y P : M.Domain) : Prop := ∀ z, z ∈ P ↔ M.InProduct X Y z

derive_membership Product

/-- All members of R are ordered pairs in the indicated rectangle. -/
def RelationOn (X Y R : M.Domain) : Prop := ∀ z ∈ R, M.InProduct X Y z

derive_membership RelationOn

theorem ordered_iff {M : MembershipModel.{u}} [M.Has .pairing] [M.Has .extensionality]
    {x y z : M.Domain} : M.Ordered x y z ↔ z = M.pair x y :=
  eval_pair 0 1 2 (cons x (cons y fun _ => z))

end TopologyByExample.Forcing.MembershipModel
