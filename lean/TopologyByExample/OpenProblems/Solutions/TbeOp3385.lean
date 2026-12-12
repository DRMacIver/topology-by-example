/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2703
public import TopologyByExample.OpenProblems.Solutions.TbeOp2536.Presentations

/-!
# Cao's Question 4.9 in the presentation by subbasic sets

This is J. Cao's Question 4.9 (*Three open problems on the Wijsman topology*): must a metrizable
space whose Vietoris hyperspace `(CL(X), T_V)` is Baire have a Baire Wijsman hyperspace
`(CL(X), T_W(d))` for every compatible metric `d`? It is the question of
`TopologyByExample.OpenProblems.Solutions.TbeOp2703`, stated with the hyperspace `NonemptyClosed X`
and the Wijsman and Vietoris topologies given by subbasic sets. The two Vietoris presentations are
homeomorphic by the identity on closed sets (`vietoris_same`), as are the two Wijsman presentations
(`TbeOp2536.same_hyperspace`), so the counterexample `TbeOp2703.Whole` answers this form
negatively as well (`disproved`).

The counterexample is the one of `TbeOp2703.lean`, written in part by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and completed by Claude. No published source recording this answer was found; it
is not claimed as new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3385

open TopologyByExample.OpenProblems TbeOp2703

/-- The two presentations of the Vietoris hyperspace are homeomorphic by the identity on closed
sets. -/
theorem vietoris_same (X : Type) [TopologicalSpace X] :
    Nonempty (@Homeomorph (VietorisHyperspace X) (SpmAndArxivSurveys.NonemptyClosed X)
      _ (SpmAndArxivSurveys.vietorisClosedTopology X)) := by
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed X) :=
    SpmAndArxivSurveys.vietorisClosedTopology X
  refine ⟨{ toFun := fun F ↦ ⟨F.val, F.property.2, F.property.1⟩,
            invFun := fun F ↦ ⟨F.val, F.property.2, F.property.1⟩,
            left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact WijsmanBaire.isOpen_upper hU
    · exact WijsmanBaire.isOpen_lower hU
  · refine continuous_generateFrom_iff.2 ?_
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
    · exact TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)

/-- Cao's Question 4.9, in the subbasic presentation, has a negative answer. -/
theorem disproved : ¬ SpmAndArxivSurveys.CaoVietorisBaireImpliesWijsmanAlwaysBaire := by
  intro h
  obtain ⟨hV⟩ := vietoris_same Whole
  obtain ⟨hW⟩ := TbeOp2536.same_hyperspace Whole
  have hb : @BaireSpace _ (SpmAndArxivSurveys.vietorisClosedTopology Whole) := by
    let := SpmAndArxivSurveys.vietorisClosedTopology Whole
    have := baireSpace_vietoris_whole
    exact hV.isOpenQuotientMap.baireSpace
  have hw := h Whole inferInstance hb inferInstance rfl
  let : TopologicalSpace (VietorisHyperspace Whole) := QagtPartQ2.wijsmanTopology Whole
  let : TopologicalSpace (SpmAndArxivSurveys.NonemptyClosed Whole) :=
    SpmAndArxivSurveys.wijsmanTopology Whole
  have := hw
  exact not_baire_wijsman hW.symm.isOpenQuotientMap.baireSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3385
