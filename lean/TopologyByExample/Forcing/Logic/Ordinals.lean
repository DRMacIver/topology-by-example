/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetLanguage

/-!
# Ordinals without assuming Foundation

Transitivity of a set and its elements is insufficient in an arbitrary
membership structure. Require strict comparison and a minimal element
in every inhabited subset. The subset quantifier is internal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable (M : MembershipModel.{u})


/-- Every element of this set is included in it. -/
def TransitiveSet (a : M.Domain) : Prop := ∀ b ∈ a, b ⊆ a

derive_membership TransitiveSet

/-- Every inhabited subset has a membership-minimal element. -/
def WellFoundedOn (a : M.Domain) : Prop :=
  ∀ b, b ⊆ a → (∃ x, x ∈ b) → ∃ x ∈ b, ∀ y ∈ b, y ∉ x

derive_membership WellFoundedOn

/-- A transitive set strictly well-ordered by membership. -/
def Ordinal (a : M.Domain) : Prop :=
  M.TransitiveSet a ∧ (∀ b ∈ a, M.TransitiveSet b ∧ b ∉ b) ∧
    (∀ x ∈ a, ∀ y ∈ a, x ∈ y ∨ x = y ∨ y ∈ x) ∧ M.WellFoundedOn a

derive_membership Ordinal

/-- The least ordinal that does not inject into the bound w. -/
def Hartogs (w a : M.Domain) : Prop :=
  M.Ordinal a ∧ ¬ M.BoundedBy a w ∧ ∀ b ∈ a, M.BoundedBy b w

derive_membership Hartogs

theorem Ordinal.mem {M : MembershipModel.{u}} {a b : M.Domain} (h : M.Ordinal a)
    (hb : b ∈ a) : M.Ordinal b :=
  ⟨(h.2.1 _ hb).1, fun _ hx => h.2.1 _ (h.1 _ hb _ hx),
    fun x hx y hy => h.2.2.1 x (h.1 _ hb x hx) y (h.1 _ hb y hy),
    fun x hx => h.2.2.2 x fun z hz => h.1 _ hb z (hx z hz)⟩

theorem Ordinal.not_self {M : MembershipModel.{u}} {a : M.Domain} (h : M.Ordinal a) :
    a ∉ a := fun ha => (h.2.1 _ ha).2 ha

end TopologyByExample.Forcing.MembershipModel
