/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Principles
public import TopologyByExample.Forcing.Logic.ChangeFoundation
public import TopologyByExample.Forcing.Logic.Answers

/-!
# Foundation and a transitive model's entire profile

Fix all the answers computed inside a transitive model of ZF. The
same values occur with either truth value of Foundation. The two
resulting structures need not be transitive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Internal TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {N : MembershipModel.{u + 1}}

namespace Internal.Answers

/-- Read the choice and countability hypotheses directly. -/
def choiceIn (M : Set ZFSet.{u}) [TransitiveZF M] : ChoiceQuestion → Prop
  | .choice => ChoiceIn M
  | .countable => CountableChoiceIn M
  | .dependent => DependentChoiceIn M
  | .unions => CountableUnionsIn M
  | .reals => RealChoiceIn M

/-- The complete assignment of a transitive model. -/
def ofClass (M : Set ZFSet.{u}) [TransitiveZF M] : Answers :=
  ⟨choiceIn M, fun c ↦ c.holds M⟩

theorem choice_iff (h : N.SameChoice M) (c : ChoiceQuestion) :
    N.Holds c.formula ↔ choiceIn M c := by
  cases c with
  | choice => exact h.choice
  | countable => exact h.cc
  | dependent => exact h.dc
  | unions => exact h.unions
  | reals => exact h.reals

theorem eq_ofClass (h : N.SameProfile (Language.view M)) : ofModel N = ofClass M := by
  unfold ofModel ofClass
  exact congr (congrArg Answers.mk (funext fun c ↦ propext (choice_iff h.axioms.sameChoice c)))
    (funext fun c ↦ propext ((h.topology c).trans (c.language M)))

theorem with_regularity (M : Set ZFSet.{u}) [TransitiveZF M] (r : Bool) :
    ∃ N : MembershipModel.{u + 1},
      N.Models ((ofClass M).require (AxiomSystem.regularity r)).theory := by
  rw [← eq_ofClass (MembershipModel.SameProfile.refl (Language.view M))]
  exact models_regularity (TransitiveZF.models M) r

theorem independent_foundation (M : Set ZFSet.{u}) [TransitiveZF M] :
    ((ofClass M).require .withCollection).Independent zfcFoundation := by
  rw [← eq_ofClass (MembershipModel.SameProfile.refl (Language.view M))]
  exact independent (TransitiveZF.models M)

end Internal.Answers

theorem TransitiveZF.with_topology (M : Set ZFSet.{u}) [TransitiveZF M] (r : Bool) :
    ∃ N : MembershipModel.{u + 1}, N.Models (AxiomSystem.regularity r).theory ∧
      N.SameChoice M ∧ ∀ c : Principle, c.read N ↔ c.holds M := by
  obtain ⟨N, hn, h⟩ := (TransitiveZF.models M).changeFoundation r
  exact ⟨N, hn, h.axioms.sameChoice, fun c ↦ (h.topology c).trans (c.language M)⟩

end TopologyByExample.Forcing
