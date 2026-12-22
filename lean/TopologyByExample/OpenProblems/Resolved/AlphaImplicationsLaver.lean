/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AlphaImplications
public import TopologyByExample.Axioms.Independence.LaverPrinciples
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Theorems.AlphaHitting

/-!
# The two universal α implications under the Laver principles and CH

Dow's implication for α₂ also gives the implication for α₁.₅ by the
ordinary inclusion between these two classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.AlphaImplications

open Alpha Forcing

/-- The Laver principles give the positive side of TBE-OP-11573. -/
theorem twoOne_of_laver (h : LaverPrinciples) : twoOne :=
  fun _ _ h₂ ↦ one_of_two_of_laver h h₂

/-- The Laver principles give the positive side of TBE-OP-11572. -/
theorem halfOne_of_laver (h : LaverPrinciples) : halfOne :=
  fun X _ h₁₂ ↦ twoOne_of_laver h X (half_two h₁₂)

/-- TBE-OP-11572 holds under the Laver principles and fails under CH. -/
def halfOneSplit : SplitByConsistentHypotheses halfOne where
  pos := LaverPrinciples
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := laverPrinciplesIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := halfOne_of_laver
  not_of_neg := not_halfOne

/-- TBE-OP-11573 holds under the Laver principles and fails under CH. -/
def twoOneSplit : SplitByConsistentHypotheses twoOne where
  pos := LaverPrinciples
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := laverPrinciplesIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := twoOne_of_laver
  not_of_neg := not_twoOne

end TopologyByExample.OpenProblems.AlphaImplications
