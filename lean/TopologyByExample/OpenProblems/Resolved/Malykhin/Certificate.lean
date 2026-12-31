/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Finish
public import TopologyByExample.OpenProblems.Resolved.Malykhin.IdealSentence
public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.Forcing.Principles.Meagre
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# The joint consistency certificate for the sequential group applications

Starting in L gives both the cardinal arithmetic and the prediction
principle for the iteration. Interpret the three sentences in the same
extension. Their conjunction can then be used as a single hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

open Cardinal CardinalCharacteristics

/-- The hypothesis used for the group applications. -/
def Hypothesis : Prop :=
  DichotomyIn (Set.univ : Set ZFSet.{0}) ∧
    ℵ₁ < boundingNumber ∧ ℵ₁ < meagreCoveringNumber

theorem witness {N : CTM.{0}} (hd : DichotomyIn N.carrier)
    (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hm : ¬ MeagreCoveringEqAleph1In N.carrier) : N.Witnesses Hypothesis := by
  have h₀ : HasSentence (fun K _ ↦ BoundingNumberEqAleph1In K) :=
    ⟨boundingNumberEqAleph1Sentence, isSentence_boundingNumberEqAleph1Sentence,
      fun _ _ ↦ satisfies_boundingNumberEqAleph1Sentence_iff⟩
  have h₁ : HasSentence (fun K _ ↦ MeagreCoveringEqAleph1In K) := exists_meagreCovering_sentence
  have h₂ : N.Witnesses (ℵ₁ < boundingNumber) :=
    CTM.Witnesses.of_sentence h₀.not ((not_congr boundingNumberEqAleph1In_univ_iff).trans
      ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm h), ne_of_gt⟩) hb
  have h₃ : N.Witnesses (ℵ₁ < meagreCoveringNumber) :=
    CTM.Witnesses.of_sentence h₁.not ((not_congr meagreCoveringEqAleph1In_univ_iff).trans
      ⟨fun h ↦ lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm h), ne_of_gt⟩) hm
  exact (CTM.Witnesses.of_sentence dichotomy_sentence Iff.rfl hd).and (h₂.and h₃)

/-- The ideal dichotomy is consistent together with large bounding and covering numbers. -/
def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨M, hL, hg, -⟩ := exists_ctm_constructible.{0}
  obtain ⟨B, h⟩ := exists_dichotomy M hg (diamondStatIn_of_satisfies_axL hL)
  let Q := B.poset B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  obtain ⟨hd, hb, hm⟩ := h G hG
  exact (witness (N := M.extend Q hG) hd hb hm).consistent

end TopologyByExample.Forcing.Malykhin
