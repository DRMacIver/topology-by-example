/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.SparseAgreement
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Bridge.BorelInBridge
public import TopologyByExample.Forcing.Bridge.BorelInSyntax
public import TopologyByExample.Forcing.Laver.SparseAgreement
public import TopologyByExample.Theorems.BorelSequencesEquiv

/-!
# The consistency of Borel’s conjecture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- A closed sentence for Borel's conjecture in terms of nested finite partitions. -/
def borelConjectureSentence : ZFFormula := BorelIn.exists_sentence.choose

theorem borelConjectureSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N borelConjectureSentence ↔ BorelIn N :=
  BorelIn.exists_sentence.choose_spec.2 N

/-- The Laver model satisfies the nested sequence formulation of Borel's conjecture. -/
theorem borelIn_laver (M : CTM.{0}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{0}} (hG : IsGeneric (laverIterPoset M) G) :
    BorelIn (M.extend (laverIterPoset M) hG).carrier :=
  BorelIn.of_sparseAgreement (sparseAgreementIn_laver M hCH hG)

/-- Borel's conjecture is consistent with ZFC. The sentence is equivalent in
the ambient universe to countability of each strong measure zero set of reals. -/
def borelConjectureConsistent : ConsistentWithZFC SelectionPrinciples.BorelConjecture where
  sentence := borelConjectureSentence
  isSentence := BorelIn.exists_sentence.choose_spec.1
  faithful := (borelConjectureSentence_iff Set.univ).trans
    (BorelIn.univ_iff.trans SelectionPrinciples.borelSequences_iff_borelConjecture)
  model := by
    obtain ⟨M, hM⟩ := exists_ctm_sparseAgreement.{0}
    exact ⟨M, (borelConjectureSentence_iff M.carrier).mpr (BorelIn.of_sparseAgreement hM)⟩

end TopologyByExample.Forcing
