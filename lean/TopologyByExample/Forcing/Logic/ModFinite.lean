/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Products
public import TopologyByExample.Forcing.Logic.Operations

/-!
# The quotient modulo finite sets in the membership language

An automorphism can be supplied as a relation. Asking for an actual
function on the power set of ω would require choosing representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

/-- P holds above some natural number. -/
def Eventually (w : M.Domain) (P : M.Domain → Prop) : Prop :=
  ∃ k ∈ w, ∀ n ∈ w, k ∈ n → P n

/-- x is included in y modulo a finite set. -/
def Below (w x y : M.Domain) : Prop := Eventually M w fun n => n ∈ x → n ∈ y

derive_membership Below unfolding Eventually

/-- x and y agree off a finite set. -/
def Agree (w x y : M.Domain) : Prop := Eventually M w fun n => n ∈ x ↔ n ∈ y

derive_membership Agree unfolding Eventually

/-- A relation on the powerset with at least one output per input. -/
def Total (p R : M.Domain) : Prop := M.RelationOn p p R ∧ ∀ x ∈ p, ∃ y ∈ p, M.Edge R x y

derive_membership Total

/-- The relation preserves and reflects almost inclusion and hits every class. -/
def LiftsOrderAut (w p R : M.Domain) : Prop :=
  (∀ x ∈ p, ∀ y ∈ p, ∀ a ∈ p, ∀ b ∈ p, M.Edge R x a → M.Edge R y b →
    (Below M w x y ↔ Below M w a b)) ∧
  ∀ y ∈ p, ∃ x ∈ p, ∃ a ∈ p, M.Edge R x a ∧ Agree M w a y

derive_membership LiftsOrderAut

/-- Membership in an output is eventually determined by pulling back along g. -/
def GivenByMap (w p R g : M.Domain) : Prop :=
  ∀ x ∈ p, ∀ y ∈ p, M.Edge R x y → Eventually M w fun n => n ∈ y ↔ ValueIn M g n x

derive_membership GivenByMap unfolding Eventually

/-- Each automorphism of the quotient modulo finite sets is induced by a map. -/
def Tr : Prop := ∃ w, M.Naturals w ∧ ∃ p, Power M w p ∧
  ∀ R, Total M p R → LiftsOrderAut M w p R → ∃ g, M.Maps w w g ∧ GivenByMap M w p R g

derive_membership Tr

end TopologyByExample.Forcing.MembershipModel.Topology
