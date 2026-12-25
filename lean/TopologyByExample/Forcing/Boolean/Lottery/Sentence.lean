/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Selection

/-!
# Closed assertions and one-step forcing

A closed formula correct over every transitive model can be used
in any ground with an empty name environment. The constructors track
semantics even when two formulas use different encodings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

/-- A model predicate expressed in the library's internal language. -/
abbrev ModelAssertion := ∀ (N : Set ZFSet.{u}), [TransitiveModel N] → Prop

/-- A single closed formula with the specified semantics at all transitive models. -/
structure SentenceFor (φ : ModelAssertion.{u}) where
  /-- The actual formula for the library's forcing relation. -/
  formula : ZFFormula
  /-- There are no free parameters. -/
  closed : formula.IsSentence
  /-- The test works in every transitive model. -/
  correct : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], Satisfies N formula ↔ φ N

namespace SentenceFor

variable {φ ψ : ModelAssertion.{u}} (a : SentenceFor φ) (b : SentenceFor ψ)

/-- Use an existential syntax certificate. -/
def ofExists (h : ∃ f : ZFFormula, f.IsSentence ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N], Satisfies N f ↔ φ N) : SentenceFor φ :=
  ⟨_, h.choose_spec.1, h.choose_spec.2⟩

/-- Negate a test. -/
def neg : SentenceFor fun N _ => ¬ φ N where
  formula := .not a.formula
  closed := a.closed
  correct N _ := (realize_not ..).trans (not_congr (a.correct N))

/-- Conjoin two tests in the same model. -/
def and : SentenceFor fun N _ => φ N ∧ ψ N where
  formula := .and a.formula b.formula
  closed := by
    change max a.formula.freeBound b.formula.freeBound = 0
    rw [show a.formula.freeBound = 0 from a.closed, show b.formula.freeBound = 0 from b.closed]
    rfl
  correct N _ := (realize_and ..).trans (and_congr (a.correct N) (b.correct N))

/-- Give a test an equivalent formulation. -/
def congr (h : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], φ N ↔ ψ N) : SentenceFor ψ :=
  ⟨a.formula, a.closed, fun N _ => (a.correct N).trans (h N)⟩

/-- Match a specified answer. -/
def signed (v : Bool) : SentenceFor fun N _ => (v ↔ φ N) := by
  cases v
  · exact a.neg.congr fun _ _ => by simp
  · exact a.congr fun _ _ => by simp

variable {M : CTM.{u}} (P : ForcingPoset M.carrier)

/-- Ask the question with no parameters in the environment. -/
def request (v : Bool) : Joint.Request P :=
  ⟨v, a.formula, fun _ => ∅, fun _ => TransitiveModel.empty_mem _, fun _ => isName_empty _⟩

theorem holds {G} (hg : IsGeneric P G) (v : Bool) :
    (a.request P v).Holds G ↔ (v ↔ φ (M.extend _ hg).carrier) := by
  have hc := fun ρ => (realize_of_isSentence a.closed ρ).trans (a.correct (M.extend P hg).carrier)
  cases v
  · exact (not_congr (hc _)).trans (by simp)
  · exact (hc _).trans (by simp)

include a in
theorem byRequests (M : CTM.{u}) : M.ByRequests (fun N => φ N.carrier) := by
  intro Q
  refine ⟨[a.request Q true], fun G hg => ?_⟩
  rw [Joint.holds_cons, and_iff_left Joint.holds_nil, a.holds Q hg]
  simp

end SentenceFor

end TopologyByExample.Forcing
