/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestDomination
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# The finite test criteria in Tall's problems

The same assignment criterion applies to the two different strict
bounds on the number of neighbourhood functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TallMatrix

open Cardinal Opit1SetTheoretic TopologyByExample.FiniteTests

/-- An exact form of the ordinary D3 question. -/
theorem op4507_iff : TallSmallWitnessNormalityUnseparated ↔
    ∃ D : Data, #D.Y = ℵ₁ ∧ #D.I < 2 ^ (ℵ₁ : Cardinal.{0}) ∧ D.Universal ∧ ¬ D.Separates :=
  obstruction_iff

/-- A positive D7 would imply D3 in the presence of an uncountable Q-set. -/
theorem op4507_of_domination {T : Set PsiPartitions.Bits} (ht : ¬ T.Countable)
    (hq : PsiPartitions.QSet T) (h : TallDominatingFamilyOmegaOneToOmegaSmall) :
    TallSmallWitnessNormalityUnseparated :=
  obstruction_of_strong (strong_of_domination ht hq h)

/-- The strict inequality in D5 changes the witness bound to the continuum. -/
theorem op4717_iff : TallCardinalInequalityWitnessNormalitySeparated ↔
    ((𝔠 : Cardinal.{0}) < 2 ^ (ℵ₁ : Cardinal.{0}) → ¬ Obstruction 𝔠) := by
  unfold TallCardinalInequalityWitnessNormalitySeparated
  rw [two_power_aleph0]
  constructor
  · rintro h hgap ⟨X, t, Y, hn, ht, hc, hd, hs, hw, hne⟩
    exact hne (h hgap X Y hn ht hc hd hs hw)
  intro h hgap X t Y hn ht hc hd hs hw
  exact Classical.byContradiction fun hne ↦ h hgap ⟨X, t, Y, hn, ht, hc, hd, hs, hw, hne⟩

end TopologyByExample.OpenProblems.Resolved.TallMatrix
