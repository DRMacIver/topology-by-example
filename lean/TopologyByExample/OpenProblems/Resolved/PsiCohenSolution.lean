/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiScaleSolution
public import TopologyByExample.Axioms.Independence.PsiCohenIndependence

/-!
# A split by consistent hypotheses for TBE-OP-3674

The Cohen matrix obstruction and the positive example from a bounding
scale give opposite answers to the catalogue statement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.PsiCohenSolution

open Opit1SetTheoretic PsiPartitions Forcing PsiScaleSolution

/-- A negative answer when all λ-sets have size at most ℵ₁ and 𝔡 is larger. -/
theorem op3674_negative (h : SmallLambdaLargeD) : ¬NyikosPseudonormalPsiLikeCardD :=
  fun hx ↦ h.not_realizes (op3674_iff.mp hx)

/-- Both sides of the catalogue problem follow from certified consistent
hypotheses, with no further hypotheses on the example spaces. -/
def split : SplitByConsistentHypotheses NyikosPseudonormalPsiLikeCardD where
  pos := CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1
  neg := SmallLambdaLargeD
  posConsistent := dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC
  negConsistent := PsiCohen.independent.toConsistentWithZFC
  of_pos := op3674
  not_of_neg := op3674_negative

end TopologyByExample.OpenProblems.Resolved.PsiCohenSolution
