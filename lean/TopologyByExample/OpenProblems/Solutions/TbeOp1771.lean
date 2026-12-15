/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DefinitionBridges
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.HurewiczSquare.Main

/-!
# A Hurewicz set whose square is Menger and fails the Hurewicz property

The construction is
`TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz`; this file
restates it with the catalogue's covering properties. This answers Samet and Tsaban,
SPM Bulletin 18, Problem 3.4 (https://arxiv.org/abs/math/0609401).

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1771

private theorem cat_menger {Z : Type} [TopologicalSpace Z] :
    OpenProblems.IsMengerSpace Z ↔ Menger Z := by
  classical
  constructor
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    refine ⟨fun n ↦ (hF n).1.toFinset, ?_, ?_⟩
    · simpa using fun n ↦ (hF n).2
    · simpa using hcover
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hcover⟩

/-- Under CH a Hurewicz set of reals can have a Menger square that fails the Hurewicz property. -/
theorem ch_hurewicz_square_menger_not_hurewicz :
    OpenProblems.SpmAndArxivSurveys.SpmChHurewiczSquareMengerNotHurewicz := by
  intro hCH
  obtain ⟨S, hS, hM, hn⟩ := HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz hCH
  exact ⟨S, OpenProblems.isHurewiczSpace_iff_hurewicz.mpr hS, cat_menger.mpr hM,
    fun h ↦ hn (OpenProblems.isHurewiczSpace_iff_hurewicz.mp h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1771
