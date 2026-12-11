/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Independence
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Separability
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Souslin

/-!
# Independence of six nonseparability problems

The same two models disagree on all three sentences. The compact cut space
gives both positive nonseparability statements. For the countably compact
case in the other model, Weiss's theorem gives compactness, and the compact
separability theorem applies. The other four catalogue propositions are
equivalent to these two in the ambient set universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

open FrontierMined

/-- A single pair of models separates all three sentences. The positive model contains
both the ordinal example and the cut space. -/
theorem contrasting_models :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4864 ∧ Satisfies N.carrier sentence4829 ∧
      Satisfies N.carrier sentence4827) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864 ∧ ¬ Satisfies N.carrier sentence4829 ∧
      ¬ Satisfies N.carrier sentence4827) := by
  obtain ⟨P, hd⟩ := exists_ctm_diamond.{0}
  have hw := diamond_witness4829 hd
  obtain ⟨N, hnc, hns⟩ := model4_joint
  exact ⟨⟨P, diamond_witness hd, hw, positive hw⟩, N, hnc, hns,
    fun h ↦ (cases4827 h).elim hns hnc⟩

/-- The two models disagree about compact nonseparable perfectly normal spaces. -/
theorem models4829 :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4829) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4829) := by
  obtain ⟨⟨P, _, hp, _⟩, N, _, hn, _⟩ := contrasting_models
  exact ⟨⟨P, hp⟩, N, hn⟩

/-- The two models disagree about countably compact nonseparable perfectly normal spaces. -/
theorem models4827 :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4827) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4827) := by
  obtain ⟨⟨P, _, _, hp⟩, N, _, _, hn⟩ := contrasting_models
  exact ⟨⟨P, hp⟩, N, hn⟩

/-- TBE-OP-4829, compact and nonseparable. -/
def independent4829 :
    IndependentOfZFC OtherPropsFrontier23T6AndNotSeparableAndCompact where
  sentence := sentence4829
  isSentence := closed4829
  faithful := faithful4829
  model := models4829.1
  model_not := models4829.2

/-- TBE-OP-4827, countably compact and nonseparable. -/
def independent4827 :
    IndependentOfZFC OtherPropsFrontier18T6AndNotSeparableAndCountCompact where
  sentence := sentence4827
  isSentence := closed4827
  faithful := faithful4827
  model := models4827.1
  model_not := models4827.2

/-- Neither direction of the compactness variant is derivable in the ZFC calculus. -/
theorem independent_sentence4829 :
    ¬ Provable zfcTheory sentence4829 ∧ ¬ Provable zfcTheory (.not sentence4829) :=
  independent4829.independent

/-- Neither direction of the countable compactness variant is derivable in the ZFC calculus. -/
theorem independent_sentence4827 :
    ¬ Provable zfcTheory sentence4827 ∧ ¬ Provable zfcTheory (.not sentence4827) :=
  independent4827.independent

/-- TBE-OP-4826, σ-compact and nonseparable. -/
def independent4826 :
    IndependentOfZFC OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact :=
  independent4829.congr op4826.symm

/-- TBE-OP-4828, sequentially compact and nonseparable. -/
def independent4828 :
    IndependentOfZFC OtherPropsFrontier19T6AndNotSeparableAndSeqCompact :=
  independent4827.congr op4828.symm

/-- TBE-OP-4945, compact Hausdorff and nonseparable. -/
def independent4945 :
    IndependentOfZFC CompactHausdorffFrontierNotSeparablePerfectlyNormal :=
  independent4829.congr op4945.symm

/-- TBE-OP-5001, compact Hausdorff and failing hereditary separability. -/
def independent5001 :
    IndependentOfZFC CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable :=
  independent4829.congr op5001.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
