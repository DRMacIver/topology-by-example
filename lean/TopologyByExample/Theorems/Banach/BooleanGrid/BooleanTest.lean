/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanCoordinates

/-!
# A linear test detecting the flag on low-cost lists

Choose one row per grid in which no marked pattern meets an unmarked
one. Sum the coordinates on the selected rows covered by marked patterns.
The resulting test agrees with the flag on every term of the list and
thus on the sum. In particular, a low-cost list cannot sum to the marker.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach.BooleanGrid

/-- On any low-cost list the flag can be read from grid coordinates. -/
theorem exists_test {l : List Pattern} (hl : (l.map cost).sum < 1) :
    ∃ S : Set (ℕ × ℕ × ℕ), ∀ w ∈ l, test S (value w) = flag (value w) := by
  classical
  choose i hi hd using fun m ↦ exists_disjoint_row _ (card_atLevel_lt hl m)
  let S : Set (ℕ × ℕ × ℕ) := {p | p.2.1 = i p.1 ∧
    ∃ w ∈ atLevel l p.1, w.marked = true ∧ p.2 ∈ w.points}
  refine ⟨S, fun w hw ↦ ?_⟩
  have hw' : w ∈ atLevel l w.level := mem_atLevel.mpr ⟨hw, rfl⟩
  rw [test_value, flag_value]
  cases hm : w.marked with
  | false =>
    rw [ite_eq_right (by decide : ¬ false = true)]
    apply Finset.sum_eq_zero
    rintro ⟨a, b⟩ hab
    refine ite_eq_right ?_
    rintro ⟨(ha : a = i w.level), v, hv, hv', hvp⟩
    subst a
    exact hd w.level v hv hv' w hw' hm b hvp hab
  | true =>
    obtain ⟨j, hj, hu⟩ := w.full hm _ (hi w.level)
    rw [ite_eq_left rfl, Finset.sum_eq_single_of_mem _ hj]
    · exact ite_eq_left ⟨rfl, w, hw', hm, hj⟩
    · rintro ⟨a, b⟩ hab hne
      refine ite_eq_right ?_
      rintro ⟨(ha : a = i w.level), -⟩
      subst a
      exact hne (Prod.ext rfl (hu b hab))

/-- A low-cost list with zero contribution on every grid sums to zero. -/
theorem sum_eq_zero_of_cost_lt_one {l : List Pattern} (hl : (l.map cost).sum < 1)
    (h : ∀ p, coordinate p (l.map value).sum = 0) : (l.map value).sum = 0 := by
  have hg : (l.map value).sum.2 = 0 := Finsupp.ext h
  obtain ⟨S, hs⟩ := exists_test hl
  have he : test S (l.map value).sum = flag (l.map value).sum := by
    rw [map_list_sum, map_list_sum, List.map_map, List.map_map]
    exact congrArg List.sum (List.map_congr_left hs)
  apply Prod.ext _ hg
  change flag (l.map value).sum = 0
  exact he.symm.trans (test_eq_zero S hg)

/-- Any list summing to the marker has cost at least one. -/
theorem one_le_cost_of_sum_marker (l : List Pattern) (h : (l.map value).sum = marker) :
    1 ≤ (l.map cost).sum := by
  by_contra! hl
  exact marker_ne_zero (h.symm.trans (sum_eq_zero_of_cost_lt_one hl fun p ↦ by simp [h]))

end TopologyByExample.Banach.BooleanGrid
