/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Weiss
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Reductions

/-!
# A common negative model for eight perfectly normal space questions

The same sentence expresses the eight propositions in the ambient set universe.
Weiss's theorem in the Solovay–Tennenbaum model gives the consistency of their
negations. Independence still requires a model satisfying the sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing FrontierMined

/-- The existence of a noncompact countably compact perfectly normal space can fail. -/
def negative4864 :
    ConsistentWithZFC (¬ OtherPropsFrontier10T6AndNotCompactAndCountCompact) where
  sentence := .not sentence4864
  isSentence := closed4864
  faithful := not_congr faithful4864
  model := by
    obtain ⟨N, _, _, hn⟩ := model4_refutes_4864
    exact ⟨N, hn⟩

/-- Only the positive model is needed to complete the independence proof. -/
def independence4864_of_model (h : ∃ N : CTM.{0}, Satisfies N.carrier sentence4864) :
    IndependentOfZFC OtherPropsFrontier10T6AndNotCompactAndCountCompact where
  sentence := sentence4864
  isSentence := closed4864
  faithful := faithful4864
  model := h
  model_not := by
    obtain ⟨N, _, _, hn⟩ := model4_refutes_4864
    exact ⟨N, hn⟩

/-- Consistency of the negative answer to TBE-OP-4862 through the same sentence. -/
def negative4862 :
    ConsistentWithZFC (¬ OtherPropsFrontier08T6AndNotLindelofAndCountCompact) :=
  negative4864.congr (not_congr op4862.symm)

/-- Consistency of the negative answer to TBE-OP-4863 through the same sentence. -/
def negative4863 :
    ConsistentWithZFC (¬ OtherPropsFrontier09T6AndNotLindelofAndSeqCompact) :=
  negative4864.congr (not_congr op4863.symm)

/-- Consistency of the negative answer to TBE-OP-4865 through the same sentence. -/
def negative4865 :
    ConsistentWithZFC (¬ OtherPropsFrontier11T6AndNotCompactAndSeqCompact) :=
  negative4864.congr (not_congr op4865.symm)

/-- Consistency of the negative answer to TBE-OP-4866 through the same sentence. -/
def negative4866 :
    ConsistentWithZFC (¬ OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact) :=
  negative4864.congr (not_congr op4866.symm)

/-- Consistency of the negative answer to TBE-OP-4867 through the same sentence. -/
def negative4867 :
    ConsistentWithZFC (¬ OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact) :=
  negative4864.congr (not_congr op4867.symm)

/-- Consistency of the negative answer to TBE-OP-4871 through the same sentence. -/
def negative4871 :
    ConsistentWithZFC (¬ OtherPropsFrontier20T6AndCountCompactAndNotWlc) :=
  negative4864.congr (not_congr op4871.symm)

/-- Consistency of the negative answer to TBE-OP-4872 through the same sentence. -/
def negative4872 :
    ConsistentWithZFC (¬ OtherPropsFrontier21T6AndSeqCompactAndNotWlc) :=
  negative4864.congr (not_congr op4872.symm)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
