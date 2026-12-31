/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.EfimovSpace.SortedRows
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.RefinedSplittingRule

/-!
# Failure of three topological statements with small splitting number

The same closed sentence refutes `A`, `B` and `K` with and without a Souslin
tree, while the uncountable `Q`-set and the values of the cardinal invariants
are retained in both models.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open UniverseProfile

/-- **Failure of `A`, `B` and `K` where `𝔰 = ℵ₁ < 𝔟` with an uncountable `Q`-set.**
The sentence holds in models with either value of the Souslin hypothesis. -/
theorem exists_sentence_refutes_sorted : ∃ φ : ZFFormula, φ.IsSentence ∧
    (Satisfies (Set.univ : Set ZFSet.{0}) φ →
      ¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧ ¬ UniverseProperty.K) ∧
    ∀ sh, ∃ N : CTM.{0}, (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Satisfies N.carrier φ := by
  obtain ⟨φ, hφ, href, h⟩ := RefinedSplittingIn.exists_refuting_sentence
  refine ⟨φ, hφ, href, fun sh ↦ ?_⟩
  obtain ⟨N, hN, hc, hR⟩ := exists_ctm_refinedSplitting_sorted.{0} sh
  exact ⟨N, hN, hc, (h _).mpr hR⟩

/-- Refined splitting in the model with a Souslin tree. -/
theorem exists_ctm_refinedSplitting_hechler_qSet :
    ∃ N : CTM.{u}, (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier :=
  exists_ctm_refinedSplitting_sorted false

/-- The refutation specialised to the model with a Souslin tree. -/
theorem exists_sentence_refutes_hechler_qSet : ∃ φ : ZFFormula, φ.IsSentence ∧
    (Satisfies (Set.univ : Set ZFSet.{0}) φ →
      ¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧ ¬ UniverseProperty.K) ∧
    ∃ N : CTM.{0}, (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Satisfies N.carrier φ := by
  obtain ⟨φ, hφ, href, h⟩ := exists_sentence_refutes_sorted
  exact ⟨φ, hφ, href, h false⟩

assert_standard_axioms exists_ctm_refinedSplitting_sorted
assert_standard_axioms exists_sentence_refutes_sorted
assert_standard_axioms exists_ctm_refinedSplitting_hechler_qSet
assert_standard_axioms exists_sentence_refutes_hechler_qSet

end TopologyByExample.Forcing.EfimovSpace
