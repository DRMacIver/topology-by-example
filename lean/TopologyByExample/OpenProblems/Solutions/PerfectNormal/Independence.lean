/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Positive
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Weiss
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Reductions

/-!
# Independence of eight perfectly normal space questions

The first-order sentence asserts that there is a perfectly normal countably
compact space which is not compact. The ordinal construction verifies it inside
a diamond model. The internal version of Weiss's theorem refutes it in the
Solovay–Tennenbaum model.

The seven further certificates use this same sentence. The equivalences with
the other catalogue propositions are proved in the ambient set universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing FrontierMined

/-- Two countable transitive models of ZFC disagree about the topological sentence. -/
theorem models4864 :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4864) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864) := by
  obtain ⟨N, _, _, hn⟩ := model4_refutes_4864
  exact ⟨model_of_4864, N, hn⟩

/-- TBE-OP-4864, existence of a noncompact countably compact perfectly normal space. -/
def independent4864 :
    IndependentOfZFC OtherPropsFrontier10T6AndNotCompactAndCountCompact where
  sentence := sentence4864
  isSentence := closed4864
  faithful := faithful4864
  model := models4864.1
  model_not := models4864.2

/-- Neither the sentence nor its negation is derivable in the library's ZFC calculus. -/
theorem independent_sentence4864 :
    ¬ Provable zfcTheory sentence4864 ∧ ¬ Provable zfcTheory (.not sentence4864) :=
  independent4864.independent

/-- TBE-OP-4862, countably compact and non-Lindelöf. -/
def independent4862 :
    IndependentOfZFC OtherPropsFrontier08T6AndNotLindelofAndCountCompact :=
  independent4864.congr op4862.symm

/-- TBE-OP-4863, sequentially compact and non-Lindelöf. -/
def independent4863 :
    IndependentOfZFC OtherPropsFrontier09T6AndNotLindelofAndSeqCompact :=
  independent4864.congr op4863.symm

/-- TBE-OP-4865, sequentially compact and noncompact. -/
def independent4865 :
    IndependentOfZFC OtherPropsFrontier11T6AndNotCompactAndSeqCompact :=
  independent4864.congr op4865.symm

/-- TBE-OP-4866, countably compact and not σ-compact. -/
def independent4866 :
    IndependentOfZFC OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact :=
  independent4864.congr op4866.symm

/-- TBE-OP-4867, sequentially compact and not σ-compact. -/
def independent4867 :
    IndependentOfZFC OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact :=
  independent4864.congr op4867.symm

/-- TBE-OP-4871, countably compact and not weakly locally compact. -/
def independent4871 :
    IndependentOfZFC OtherPropsFrontier20T6AndCountCompactAndNotWlc :=
  independent4864.congr op4871.symm

/-- TBE-OP-4872, sequentially compact and not weakly locally compact. -/
def independent4872 :
    IndependentOfZFC OtherPropsFrontier21T6AndSeqCompactAndNotWlc :=
  independent4864.congr op4872.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
