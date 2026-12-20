/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LuzinPairSolutions
public import TopologyByExample.Axioms.Independence.MillerPrinciples
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Resolved.GammaPairSolutions
public import TopologyByExample.OpenProblems.Resolved.SelectionAndReals

/-!
# Certified hypotheses for Menger productivity and finite ω-selection

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.Miller

open Forcing SelectionPrinciples SelectionAndReals

/-- TBE-OP-0145 follows from the jointly consistent Miller principles
and fails under CH. -/
def productiveSplit : SplitByConsistentHypotheses MengerConsistentlyProductive where
  pos := MillerPrinciples
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := millerPrinciplesIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := productive
  not_of_neg := TbeOp0145.not_menger_productive

/-- TBE-OP-2177 follows from the jointly consistent Miller principles
and fails under CH. -/
def additiveSplit : SplitByConsistentHypotheses SfinOmegaOmegaConsistentlyAdditive where
  pos := MillerPrinciples
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := millerPrinciplesIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := additive
  not_of_neg := GammaPair.not_additive_of_ch

/-- TBE-OP-2608, finite selection from open γ-covers to ω-covers. -/
def gammaAdditiveSplit :
    SplitByConsistentHypotheses Opit2Ch01To17.TsabanSfinGammaOmegaConsistentlyAdditive where
  pos := MillerPrinciples
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := millerPrinciplesIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := gamma_additive
  not_of_neg := not_gamma_additive

/-- TBE-OP-4289, finite selection from countable Borel ω-covers. -/
def borelAdditiveSplit : SplitByConsistentHypotheses SfinBorelOmegaOmegaConsistentlyAdditive where
  pos := MillerPrinciples
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := millerPrinciplesIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := borel_additive
  not_of_neg := not_borel_additive

end TopologyByExample.OpenProblems.Solutions.Miller
