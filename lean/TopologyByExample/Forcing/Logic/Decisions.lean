/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingRows

/-!
# Deciding complete profiles and obtaining countable models

The finite questions about choice and topology can all be decided
at one strengthening. The resulting profile has a countable model
of the forced theory, even when no generic filter through the
particular forcing order is available in the metatheory.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

open Internal

variable {T : AxiomSystem}

/-- The public list is indexed by the same constructors as the formulas. -/
def questions : List (ChoiceQuestion ⊕ Principle) :=
  [.inl .choice, .inl .dependent, .inl .countable, .inl .reals, .inl .unions,
   .inr .L, .inr .N, .inr .K, .inr .T, .inr .A, .inr .B, .inr .J, .inr .V,
   .inr .I, .inr .Hp, .inr .F, .inr .Mp, .inr .Al, .inr .Tr]

theorem in_questions (i : ChoiceQuestion ⊕ Principle) : i ∈ questions := by
  cases i with
  | inl c => cases c <;> decide
  | inr c => cases c <;> decide

/-- Force a simultaneous answer to all nineteen questions. -/
theorem ForcesTheory.decides_profile (h : S.ForcesTheory p T.theory) :
    P.DenseBelow p (fun q => ∃ a : Answers, S.ForcesTheory q (a.require T).theory) := by
  let f : ChoiceQuestion ⊕ Principle → ZFFormula :=
    Sum.elim ChoiceQuestion.formula Principle.formula
  have hc : ∀ φ ∈ questions.map f, φ.IsSentence := by
    intro φ hφ
    obtain ⟨c, _, rfl⟩ := List.mem_map.mp hφ
    cases c with
    | inl c => exact c.closed
    | inr c => exact c.closed
  apply (S.decides_list p _ hc).map
  intro q hq hdec
  have hh (i) := (hdec (f i) (List.mem_map.mpr ⟨i, in_questions i, rfl⟩)).answers
  exact ⟨⟨fun c => S.Forces q c.formula, fun c => S.Forces q c.formula⟩,
    (forces_answers _ _).mpr ⟨h.mono hq, fun c => hh (.inl c), fun c => hh (.inr c)⟩⟩

theorem ForcesTheory.model (h : S.ForcesTheory p T.theory) :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models T.theory := by
  obtain ⟨M, he, hm, _⟩ := countermodel (fun _ => T.isSentence) h.consistent
  exact ⟨M, he, hm⟩

theorem ForcesTheory.witness (h : S.ForcesTheory p T.theory)
    (hc : φ.IsSentence) (hf : S.Forces p φ) :
    ∃ M : MembershipModel.{0}, M.Enumerated ∧ M.Models T.theory ∧ M.Holds φ := by
  obtain ⟨M, he, hm⟩ := ((forces_assuming hc).mpr ⟨h, hf⟩).model
  exact ⟨M, he, (M.models_assuming _ hc).mp hm⟩

/-- A forced complete profile survives either choice about Foundation. -/
theorem ForcesTheory.changeFoundation {a : Answers}
    (h : S.ForcesTheory p (a.require .zf).theory) (b : Bool) :
    ∃ N : MembershipModel.{0}, N.Enumerated ∧
      N.Models (a.require (.regularity b)).theory := by
  obtain ⟨M, _, hm⟩ := h.model
  obtain ⟨hz, hc, ht⟩ := (a.models _ M).mp hm
  obtain ⟨N, hn, he⟩ := hz.changeFoundation b
  have hh := (a.models (.regularity b) N).mpr
    ⟨hn, fun c => (c.agrees he.axioms).trans (hc c), fun c => (he.topology c).trans (ht c)⟩
  obtain ⟨V, hv, hv', _⟩ := countermodel (fun _ => (a.require (.regularity b)).isSentence)
    hh.consistent
  exact ⟨V, hv, hv'⟩

end NameModel

end TopologyByExample.Forcing
