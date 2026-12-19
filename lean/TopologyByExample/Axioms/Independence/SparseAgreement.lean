/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.SparseAgreement
public import TopologyByExample.Forcing.Bridge.AgreementInSyntax
public import TopologyByExample.Forcing.Bridge.AgreementInBridge
public import TopologyByExample.Forcing.Bridge.Basic

/-!
# Consistency of sparse agreement

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- A closed sentence expressing sparse agreement. -/
def sparseAgreementSentence : ZFFormula := SparseAgreementIn.exists_sentence.choose

theorem sparseAgreementSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N sparseAgreementSentence ↔ SparseAgreementIn N :=
  SparseAgreementIn.exists_sentence.choose_spec.2 N

/-- The Laver model witnesses consistency of sparse agreement. -/
def sparseAgreementConsistent : ConsistentWithZFC SelectionPrinciples.SparseAgreement where
  sentence := sparseAgreementSentence
  isSentence := SparseAgreementIn.exists_sentence.choose_spec.1
  faithful := (sparseAgreementSentence_iff Set.univ).trans SparseAgreementIn.univ_iff
  model := by
    obtain ⟨M, hM⟩ := exists_ctm_sparseAgreement.{0}
    exact ⟨M, (sparseAgreementSentence_iff M.carrier).mpr hM⟩

end TopologyByExample.Forcing
