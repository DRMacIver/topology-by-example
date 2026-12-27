/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Survival
public import TopologyByExample.Theorems.WeightedRemoval.Weight

/-!
# Candidates after deletion of a set of infinite weight

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set
open TopologicalSpace Conj5Restoration

open scoped NNReal ENNReal

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  (w : X → ℝ≥0) {A : Set X}

/-- A positive deletion leaving the whole complement a candidate. -/
theorem exists_infinite_weight_good (hA : weight w A = ∞)
    (h : ∀ D ⊆ A, weight w D ≠ ∞ → Good Dᶜ) :
    ∃ B ⊆ A, B.Countable ∧ weight w B = ∞ ∧ Good Bᶜ := by
  obtain ⟨B, hb, hc, hw, hg⟩ := (weightIdeal w).exists_good (subset_univ A)
    (not_not.mpr hA) fun D hd hi ↦ by simpa only [compl_eq_univ_sdiff] using h D hd hi
  exact ⟨B, hb, hc, not_not.mp hw, by simpa only [compl_eq_univ_sdiff] using hg⟩

/-- A positive deletion leaving a candidate somewhere in the complement.
The witnesses in the hypothesis need not agree. -/
theorem exists_infinite_weight_survives (ha : A.Countable) (hA : weight w A = ∞)
    (h : ∀ D ⊆ A, weight w D ≠ ∞ → Survives Dᶜ) :
    ∃ B ⊆ A, weight w B = ∞ ∧ Survives Bᶜ := by
  obtain ⟨B, hb, hw, hg⟩ := (weightIdeal w).exists_survives isOpen_univ.isGδ ha
    (not_not.mpr hA) fun D hd hi ↦ by simpa only [compl_eq_univ_sdiff] using h D hd hi
  exact ⟨B, hb, not_not.mp hw, by simpa only [compl_eq_univ_sdiff] using hg⟩

end TopologyByExample.WeightedRemoval
