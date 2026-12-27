/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LutzerGDeltaDiagonal

/-!
# Two-sided limit points of separable ordered spaces with a Gδ diagonal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.SorgenfreySubspaces

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X] [SeparableSpace X]

/-- Points that are limits from both sides. -/
def twoSided (X : Type*) [TopologicalSpace X] [LinearOrder X] : Set X :=
  {x | 𝓝[<] x ≠ ⊥ ∧ 𝓝[>] x ≠ ⊥}

theorem secondCountable_of_diagonal (h : IsGδ (diagonal X)) : SecondCountableTopology X := by
  have := LutzerGDeltaDiagonal.metrizableSpace h
  let := metrizableSpaceMetric X
  infer_instance

/-- The exceptions are jumps and possible endpoints, even when isolated points are allowed. -/
theorem countable_compl_twoSided (h : IsGδ (diagonal X)) : (twoSided X)ᶜ.Countable := by
  have := secondCountable_of_diagonal h
  refine (countable_setOfPred_isolated_left.union countable_setOfPred_isolated_right).mono ?_
  intro x hx
  by_cases hl : 𝓝[<] x = ⊥
  · exact Or.inl hl
  exact Or.inr (by_contra fun hr ↦ hx ⟨hl, hr⟩)

theorem secondCountable_twoSided (h : IsGδ (diagonal X)) :
    SecondCountableTopology (twoSided X) := by
  have := secondCountable_of_diagonal h
  infer_instance

end TopologyByExample.SorgenfreySubspaces
