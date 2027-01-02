/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Isomorphism
public import TopologyByExample.Forcing.Logic.GenericExtension

/-!
# Comparison with another valuation of names

Any valuation of all names onto a structure which agrees with the
filter on atoms presents exactly the quotient. In applications the
other valuation is the usual recursive evaluation of a set name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v w

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}
  {F : P.Filter}

/-- Identify the quotient with another membership model by checking atoms. -/
def valuationIso (S : NameModel.{u,v} P) (F : P.Filter) {M : MembershipModel.{w}}
    (f : S.Name → M.Domain) (onto : ∀ y, ∃ x, f x = y)
    (eq : ∀ x y, (S.equality F).r x y ↔ f x = f y)
    (mem : ∀ x y, S.belongs F x y ↔ M.mem (f x) (f y)) :
    (S.extension F).Iso M where
  map := Quotient.lift f fun x y => (eq x y).mp
  inj := by
    intro x y h
    obtain ⟨a, rfl⟩ := named x
    obtain ⟨b, rfl⟩ := named y
    exact (value_eq a b).mpr ((eq a b).mpr h)
  onto := by
    intro y
    obtain ⟨x, rfl⟩ := onto y
    exact ⟨S.value F x, rfl⟩
  mem := by
    intro x y
    obtain ⟨a, rfl⟩ := named x
    obtain ⟨b, rfl⟩ := named y
    exact mem a b

end NameModel

end TopologyByExample.Forcing
