/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NaturalNumbers

/-!
# Notation for an arbitrary membership relation

Use `open scoped MembershipModel` to work with ∈ and ⊆ on the domain
of a membership structure. No existence axiom is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable (M : MembershipModel.{u})


/-- Inclusion for the interpreted membership relation. -/
def Included (a b : M.Domain) : Prop := ∀ x, M.mem x a → M.mem x b

/-- Use the membership relation of this structure for `∈`. -/
scoped instance membership : Membership M.Domain M.Domain := ⟨fun a x => M.mem x a⟩
/-- Use inclusion as evaluated in this structure for `⊆`. -/
scoped instance inclusion : HasSubset M.Domain := ⟨M.Included⟩

/-- The formula asserting inclusion of two sets. -/
abbrev Included.formula := ZFFormula.subset

theorem Included.eval_formula (i j : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i j) ρ ↔ ρ i ⊆ ρ j := by
  rw [formula, subset, eval_ball]
  rfl

/-- The formula specifying the least inductive set. -/
abbrev Naturals.formula := ZFFormula.isNaturalNumbers

theorem Naturals.eval_formula (i : Nat) (ρ : Nat → M.Domain) :
    M.eval (formula i) ρ ↔ M.Naturals (ρ i) :=
  eval_isNaturalNumbers _ _

end TopologyByExample.Forcing.MembershipModel
