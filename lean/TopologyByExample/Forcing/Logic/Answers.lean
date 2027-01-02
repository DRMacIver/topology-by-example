/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Prescribe
public import TopologyByExample.Forcing.Logic.SwitchPrinciples

/-!
# Independence of Foundation with a complete topology and choice profile

Keep all five choice and countability answers and all fourteen
topology answers in a single model. We keep Collection as well as
Replacement. The independence conclusion concerns proofs in the
first-order calculus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

/-- The choice and countability sentences that work without Foundation. -/
inductive ChoiceQuestion where
  | choice | dependent | countable | reals | unions
  deriving DecidableEq, Repr

namespace ChoiceQuestion

/-- The sentence attached to a question about choice. -/
def formula : ChoiceQuestion → ZFFormula
  | .choice => choiceFunctions
  | .dependent => dependentChoice
  | .countable => countableChoice
  | .reals => countableRealChoice
  | .unions => countableUnions

theorem closed (c : ChoiceQuestion) : c.formula.IsSentence := by cases c <;> rfl

theorem agrees (c : ChoiceQuestion) {N M : MembershipModel.{u}} (h : N.Agrees M) :
    N.Holds c.formula ↔ M.Holds c.formula := by
  cases c with
  | choice => exact h.choice
  | dependent => exact h.dc
  | countable => exact h.cc
  | reals => exact h.reals
  | unions => exact h.unions

end ChoiceQuestion

namespace Internal

/-- The complete joint truth assignment, independent of the universe level. -/
structure Answers where
  /-- Answers to the choice questions. -/
  choice : ChoiceQuestion → Prop
  /-- Answers to the topology questions. -/
  topology : Principle → Prop

namespace Answers

/-- Read the choice and topology answers in one membership structure. -/
def ofModel (M : MembershipModel.{u}) : Answers :=
  ⟨fun c => M.Holds c.formula, fun c => c.read M⟩

/-- All the answers are asserted, including the negative ones. -/
def require (a : Answers) (T : AxiomSystem) : AxiomSystem :=
  (T.prescribe ChoiceQuestion.formula ChoiceQuestion.closed a.choice).prescribe
    Principle.formula Principle.closed a.topology

theorem models (a : Answers) (T : AxiomSystem) (M : MembershipModel.{u}) :
    M.Models (a.require T).theory ↔ M.Models T.theory ∧
      (∀ c : ChoiceQuestion, M.Holds c.formula ↔ a.choice c) ∧
      (∀ c : Principle, c.read M ↔ a.topology c) := by
  rw [require, M.models_prescribe, M.models_prescribe, and_assoc]
  exact and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun c => iff_congr (c.meaning M) Iff.rfl

theorem agrees {N M : MembershipModel.{u}} (h : N.SameProfile M) (T : AxiomSystem)
    (hn : N.Models T.theory) : N.Models ((ofModel M).require T).theory :=
  ((ofModel M).models T N).mpr ⟨hn, fun c => c.agrees h.axioms, h.topology⟩

/-- With every answer specified, one can still vary Foundation. -/
theorem models_regularity {M : MembershipModel.{u}} (h : M.Models AxiomSystem.zf.theory)
    (b : Bool) : ∃ N : MembershipModel.{u},
      N.Models ((ofModel M).require (AxiomSystem.regularity b)).theory := by
  obtain ⟨N, hn, he⟩ := h.changeFoundation b
  exact ⟨N, agrees he _ hn⟩

theorem independent {M : MembershipModel.{u}} (h : M.Models AxiomSystem.zf.theory) :
    ((ofModel M).require .withCollection).Independent zfcFoundation := by
  obtain ⟨N, hn, he⟩ := h.changeFoundation false
  obtain ⟨hbase, hf⟩ := (N.models_regularity _).mp hn
  exact AxiomSystem.independent_of_models (agrees (.refl M) _ h.reduct)
    (h _ (.inl ⟨.foundation, trivial, rfl⟩)) (agrees he _ hbase)
    (fun e => Bool.noConfusion (hf.mp e))

end Answers
end Internal

end TopologyByExample.Forcing
