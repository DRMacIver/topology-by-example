/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Examples
public import TopologyByExample.Axioms.Independence.Constructibility
public import TopologyByExample.Axioms.Independence.MeagreCovering
public import TopologyByExample.Theorems.DescriptiveSetTheory.VidnyanszkyFromL

/-!
# Two conditional splits for the localized variants

These certificates concern stronger questions. The formal statements record
implications from hypotheses with consistency certificates, as in
`Forcing.SplitByConsistentHypotheses`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Forcing DescriptiveSetTheory Cardinal CardinalCharacteristics

/-- Use the two certified hypotheses with the indicated topological implications. -/
def splitFromCuts (P : Prop) (hp : VidnyanszkyCoanalyticInduction → P)
    (hn : meagreCoveringNumber ≠ ℵ₁ → ¬P) : SplitByConsistentHypotheses P where
  pos := Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}
  neg := meagreCoveringNumber ≠ ℵ₁
  posConsistent := axLConsistentWithZFC
  negConsistent := meagreCoveringEqAleph1IndependentOfZFC.consistentNot
  of_pos := fun h ↦ hp (vidnyanszkyCoanalyticInduction_of_satisfies_axL h)
  not_of_neg := hn

/-- The existence question with localized cuts splits between constructibility
and the large covering number of the meagre ideal. -/
def localizedPolishSplit : SplitByConsistentHypotheses LocalizedPolishExample :=
  splitFromCuts _ localized_of_induction not_localized_of_cov_ne

/-- The same split already occurs for analytic subsets of the suspension with
the mixing and monochromatic graph conditions. -/
def analyticMixingSplit : SplitByConsistentHypotheses AnalyticMixingExample :=
  splitFromCuts _ mixing_of_induction not_mixing_of_cov_ne

end TopologyByExample.LiphamComplexity
