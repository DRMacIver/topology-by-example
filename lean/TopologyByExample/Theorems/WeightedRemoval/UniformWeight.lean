/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Uniform
public import TopologyByExample.Theorems.WeightedRemoval.Weight

/-!
# Simultaneous deletion of a set of infinite total weight

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

open scoped NNReal ENNReal

/-- On countably many Polish biconnected spaces with partially shared
labels, a single infinite-weight deletion works for all of them. -/
theorem simultaneous_weight {L ι : Type*} [Countable ι] (w : L → ℝ≥0) {A : Set L}
    (ha : A.Countable) (hw : weight w A = ∞)
    {X : ι → Type*} [∀ i, TopologicalSpace (X i)] [∀ i, PolishSpace (X i)]
    [∀ i, BiconnectedSpace (X i)] (f : ∀ i, Labelling L (X i)) (whole : ι → Bool)
    (h : ∀ i, ∀ D ⊆ A, weight w D ≠ ∞ → Retains (whole i) ((f i).marked D)ᶜ) :
    ∃ B ⊆ A, weight w B = ∞ ∧ ∀ i, Retains (whole i) ((f i).marked B)ᶜ := by
  obtain ⟨B, hb, hi, hr⟩ :=
    (weightIdeal w).simultaneous_retains ha (not_not.mpr hw) f whole h
  exact ⟨B, hb, not_not.mp hi, hr⟩

end TopologyByExample.WeightedRemoval
