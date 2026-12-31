/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedMAD
public import TopologyByExample.Theorems.AlphaProductsApex

/-!
# Failure of α₄ and sequentiality in squares without additional axioms

Glue together the two matrix spaces arising from the labelled family
at their corners. The labelled construction supplies all four
conditions used by the product obstruction, in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set

namespace TopologyByExample.Alpha.Crossed

open Labels

/-- The two test systems exist in ZFC. -/
theorem tests_zfc : Nonempty Pair := ⟨incompatible⟩

/-- A single nonisolated point suffices for both failures. -/
theorem one_corner_zfc :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T1Space X ∧ AlmostDiscreteSpace X ∧
      FrechetUrysohnSpace X ∧ Space .four X ∧ ¬Space .three X ∧
      ¬Space .four (X × X) ∧ ¬Space .four (ℕ → X) ∧
      ¬SequentialSpace (X × X) ∧ ¬SequentialSpace (ℕ → X) := by
  let p := incompatible
  exact ⟨Joined p, inferInstance, countable_joined p, t1_joined p, almostDiscrete_joined p,
    frechet_joined p, four_joined p, not_three_joined p, not_four_joined_square p,
    not_four_joined_power p, not_sequential_joined_square p, not_sequential_joined_power p⟩

end TopologyByExample.Alpha.Crossed
