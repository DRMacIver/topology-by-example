/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Weight
public import TopologyByExample.Theorems.WeightedRemoval.Connected

/-!
# Removing a set of infinite weight

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

open scoped NNReal ENNReal

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
  [CompletelyNormalSpace X]

/-- If every finite-weight deletion within A leaves a connected complement,
one can delete a countable subset of A of infinite weight as well. -/
theorem exists_infinite_weight_preconnected (w : X → ℝ≥0) {A : Set X}
    (hA : weight w A = ∞)
    (h : ∀ D ⊆ A, weight w D ≠ ∞ → IsPreconnected Dᶜ) :
    ∃ B ⊆ A, B.Countable ∧ weight w B = ∞ ∧ IsPreconnected Bᶜ := by
  obtain ⟨B, hb, hc, hw, ht⟩ := (weightIdeal w).exists_preconnected h (not_not.mpr hA)
  exact ⟨B, hb, hc, not_not.mp hw, ht⟩

end TopologyByExample.WeightedRemoval
