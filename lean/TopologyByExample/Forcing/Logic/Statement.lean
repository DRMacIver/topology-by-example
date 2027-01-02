/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Transitive
public import TopologyByExample.Forcing.Logic.Consequences

/-!
# Using a model-relative statement as an axiom

A code keeps a fixed sentence and a theorem explaining its interpretation.
It can be combined with other codes and used with any background theory.
When the same statement has multiple proofs, the sentence is held fixed.
All interpretations here are in transitive ZF models. Soundness and the
independence conclusion refer to the unrestricted first-order calculus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- An assertion relative to the sets available in a transitive model of ZF. -/
abbrev ZFProperty := (M : Set ZFSet.{u}) → [TransitiveZF M] → Prop

/-- One closed sentence expresses the assertion in every transitive model of ZF. -/
abbrev HasSentenceZF (Q : ZFProperty.{u}) : Prop :=
  ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ M [TransitiveZF M], Satisfies M φ ↔ Q M

/-- One fixed sentence for a property of transitive models of ZF. -/
structure Statement (Q : ZFProperty.{u}) where
  /-- The first-order formula. -/
  sentence : ZFFormula
  /-- There are no free variables. -/
  closed : sentence.IsSentence
  /-- No Choice assumption is needed for the correspondence. -/
  iff_satisfies : ∀ (M : Set ZFSet.{u}) [TransitiveZF M], Satisfies M sentence ↔ Q M

variable {Q R : ZFProperty.{u}}

/-- Choose a fixed representative independently of any particular model. -/
def HasSentenceZF.statement (h : HasSentenceZF Q) : Statement Q :=
  ⟨h.choose, h.choose_spec.1, h.choose_spec.2⟩

/-- Read a first-order statement on the underlying membership structure. -/
theorem Statement.holds_ofClass {Q : ZFProperty.{u}} (s : Statement Q)
    (M : Set ZFSet.{u}) [TransitiveZF M] :
    (MembershipModel.ofClass M TransitiveZF.nonempty).Holds s.sentence ↔ Q M :=
  (MembershipModel.holds_ofClass _ s.closed).trans (s.iff_satisfies M)

namespace Statement

variable (p : Statement Q) {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N]

/-- Forget the particular choice of code. -/
theorem hasSentence (p : Statement Q) : HasSentenceZF Q := ⟨p.sentence, p.closed, p.iff_satisfies⟩

/-- Retain the literal negation of the original sentence. -/
protected def not : Statement (fun M _ ↦ ¬ Q M) :=
  ⟨.not p.sentence, p.closed, fun M _ ↦ not_congr (p.iff_satisfies M)⟩

/-- Conjoin two statements and their interpretation proofs. -/
protected def and (q : Statement R) : Statement (fun M _ ↦ Q M ∧ R M) where
  sentence := .and p.sentence q.sentence
  closed := by
    change max _ _ = 0
    rw [p.closed, q.closed]
    rfl
  iff_satisfies M _ := and_congr (p.iff_satisfies M) (q.iff_satisfies M)

/-- Work over T plus this particular sentence. -/
def assuming (T : AxiomSystem) : AxiomSystem := T.assuming p.sentence p.closed

/-- Adding a closed sentence records exactly one additional obligation. -/
theorem trueIn (T : AxiomSystem) : (p.assuming T).TrueIn M ↔ T.TrueIn M ∧ Q M := by
  constructor
  · intro h
    exact ⟨fun ψ hψ ↦ h ψ (T.assuming_extends _ p.closed ψ hψ),
      (p.iff_satisfies M).mp (h _ (.inr (.inl rfl)))⟩
  rintro ⟨hm, hp⟩ ψ (h | rfl | h)
  · exact hm ψ (.inl h)
  · exact (p.iff_satisfies M).mpr hp
  exact hm ψ (.inr h)

theorem trueIn_zf : (p.assuming .zf).TrueIn M ↔ Q M :=
  (p.trueIn .zf).trans (and_iff_right satisfies_zfTheory)

theorem not_provable {T : AxiomSystem} (hm : T.TrueIn M) (h : ¬ Q M) :
    ¬ Provable T.theory p.sentence :=
  fun hp ↦ h ((p.iff_satisfies M).mp
    (hp.satisfies_of_sentences (fun _ ↦ T.isSentence) hm))

theorem independent {T : AxiomSystem} (hm : T.TrueIn M) (hp : Q M)
    (hn : T.TrueIn N) (hq : ¬ Q N) : T.Independent p.sentence :=
  ⟨p.not_provable hn hq, p.not.not_provable hm (fun h ↦ h hp)⟩

/-- Refuting a ZF theorem requires no extra theory checks on the countermodel. -/
theorem not_provable_zf (h : ¬ Q M) : ¬ Provable zfTheory p.sentence :=
  p.not_provable (T := .zf) satisfies_zfTheory h

theorem independent_zf (hp : Q M) (hq : ¬ Q N) :
    AxiomSystem.zf.Independent p.sentence :=
  p.independent satisfies_zfTheory hp satisfies_zfTheory hq

end Statement

end TopologyByExample.Forcing
