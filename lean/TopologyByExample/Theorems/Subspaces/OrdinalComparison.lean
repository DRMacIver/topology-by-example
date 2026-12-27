/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.OrderClosed

/-!
# Refining covers defined by ordinal comparisons

A family of continuous ordinal-valued functions attains its pointwise minimum
at a nonempty set of indices. For each index the locus where it attains the
minimum is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Subspaces

variable {Y ι A : Type*} [TopologicalSpace Y] [LinearOrder A] [WellFoundedLT A]
  [TopologicalSpace A] [OrderClosedTopology A]

/-- A cover by comparisons with a common threshold has a closed shrinking.
The threshold may depend arbitrarily on the point. -/
theorem closed_shrinking_of_wellOrder_comparisons (f : ι → Y → A) (hf : ∀ i, Continuous (f i))
    (a : Y → A) (h : ∀ y, ∃ i, f i y < a y) :
    ∃ C : ι → Set Y, (∀ i, IsClosed (C i)) ∧ (∀ i, C i ⊆ {y | f i y < a y}) ∧
      ⋃ i, C i = univ := by
  let C (i : ι) := ⋂ j, {y | f i y ≤ f j y}
  refine ⟨C, fun i ↦ isClosed_iInter fun j ↦ isClosed_le (hf i) (hf j), fun i y hy ↦ ?_,
    eq_univ_of_forall fun y ↦ ?_⟩
  · obtain ⟨j, hj⟩ := h y
    exact lt_of_le_of_lt (mem_iInter.mp hy j) hj
  · obtain ⟨j, _⟩ := h y
    let S := range fun i ↦ f i y
    obtain ⟨i, hi⟩ := wellFounded_lt.min_mem S ⟨_, mem_range_self j⟩
    refine mem_iUnion.mpr ⟨i, mem_iInter.mpr fun k ↦ le_of_not_gt fun hk ↦ ?_⟩
    exact wellFounded_lt.not_lt_min S (mem_range_self k) (hi ▸ hk)

end TopologyByExample.Subspaces
