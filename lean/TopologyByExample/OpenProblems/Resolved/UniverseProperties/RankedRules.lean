/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.Theorems.SplittingCompacta.Ranked
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.SplittingCompacta
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.SupportedSplitting.Construct
import TopologyByExample.Theorems.UniverseProperties.SupportedSplittingNumber

/-!
# Topological consequences of ranked splitting

An uncountable family of splitting reals with supports gives a countably compact dense
system and a small splitting family. With the coloring property one also obtains a
compactum witnessing the failures of A and B.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty UniversePrinciple SplittingCompacta Cardinal

private theorem size_index : ℵ₁ ≤ #OrdinalCombinatorics.OmegaOne := by
  change ℵ₁ ≤ #(Ordinal.omega _).ToType
  rw [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]

/-- The splitting compactum refutes sequentiality at countable tightness. -/
theorem RK_imp_not_A (h : RankedSplitting) : ¬A := fun ha ↦
  A_iff_catalogue.mp ha (OpenProblems.SplittingCompacta.op1340_of_splittingPrinciple
    h.splittingPrinciple)

/-- The same completely normal compactum fails to be sequentially compact. -/
theorem RK_imp_not_B (h : RankedSplitting) : ¬B := fun hb ↦
  B_iff_catalogue.mp hb (OpenProblems.SplittingCompacta.op1343_of_splittingPrinciple
    h.splittingPrinciple)

/-- Ranked splitting gives a countably compact dense system. -/
theorem RK_imp_CD (h : RankedSplitting) : CD := by
  obtain ⟨_, _, hs, -⟩ := h
  exact hs.existsCompactDenseSystem size_index

/-- Ranked splitting gives a splitting family of size ℵ₁. -/
theorem RK_imp_D (h : RankedSplitting) : D := by
  obtain ⟨_, _, hs, -⟩ := h
  exact D_iff.mpr (hs.splittingNumber_eq size_index)

assert_standard_axioms RK_imp_not_A
assert_standard_axioms RK_imp_not_B
assert_standard_axioms RK_imp_CD
assert_standard_axioms RK_imp_D

end TopologyByExample.UniverseRules
