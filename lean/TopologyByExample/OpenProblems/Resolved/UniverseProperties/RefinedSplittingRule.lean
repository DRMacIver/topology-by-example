/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Bridge
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TreeSplittingRule

/-!
# Refined splitting and three topological statements

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.EfimovSpace

/-- A single closed sentence for the refined splitting principle refutes `A`, `B` and `K`. -/
theorem RefinedSplittingIn.exists_refuting_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    (Satisfies (Set.univ : Set ZFSet.{0}) φ →
      ¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧ ¬ UniverseProperty.K) ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ RefinedSplittingIn M) := by
  obtain ⟨φ, hφ, h⟩ := RefinedSplittingIn.exists_sentence
  refine ⟨φ, hφ, fun hu ↦ ?_, h⟩
  have ht := ((h _).mp hu).treeSplitting
  exact ⟨UniverseRules.treeSplitting_imp_not_A ht, UniverseRules.treeSplitting_imp_not_B ht,
    UniverseRules.treeSplitting_imp_not_K ht⟩

end TopologyByExample.Forcing.EfimovSpace
