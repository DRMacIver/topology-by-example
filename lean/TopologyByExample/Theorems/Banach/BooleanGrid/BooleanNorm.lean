/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanTest
public import Mathlib.Analysis.Normed.Group.Basic

/-!
# The metric of the Boolean grid group

The weighted length of an element with a nonzero grid coordinate is
bounded below by the cost at that level. The remaining nonzero generator
has norm one by the incidence argument. Thus the weighted length is a norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.BooleanGrid

/-- A list too cheap to use a given level contributes zero at that level. -/
theorem coordinate_eq_zero_of_cost_lt (p : ℕ × ℕ × ℕ) {l : List Pattern}
    (hl : (l.map cost).sum < ((p.1 + 1 : ℕ) : ℝ)⁻¹) :
    coordinate p (l.map value).sum = 0 := by
  induction l with
  | nil => simp
  | cons w l ih =>
    rw [List.map_cons, List.sum_cons] at hl
    have hw : w.level ≠ p.1 := by
      intro he
      have ha := (le_add_of_nonneg_right
        (weightedLength.cost_nonneg (fun w ↦ (cost_pos w).le) l)).trans_lt hl
      rw [cost, he] at ha
      exact lt_irrefl _ ha
    rw [List.map_cons, List.sum_cons, map_add, coordinate_value_other hw,
      ih ((le_add_of_nonneg_left (cost_pos w).le).trans_lt hl), zero_add]

/-- Every element of length zero admits arbitrarily cheap representations. -/
theorem exists_list_of_length_zero {x : Carrier} (hx : weightedLength value cost x = 0)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ l : List Pattern, (l.map value).sum = x ∧ (l.map cost).sum < δ := by
  by_contra! h
  have he := weightedLength.lower value cost (x := x) (min_le_left 1 δ)
    (fun l hl ↦ (min_le_right _ _).trans (h l hl))
  rw [hx] at he
  exact (lt_min one_pos hδ).not_ge he

/-- The weighted word length separates zero from every nonzero element. -/
theorem eq_zero_of_length_zero (x : Carrier) (hx : weightedLength value cost x = 0) : x = 0 := by
  have hg (p : ℕ × ℕ × ℕ) : coordinate p x = 0 := by
    obtain ⟨l, rfl, hl⟩ := exists_list_of_length_zero hx
      (by positivity : 0 < ((p.1 + 1 : ℕ) : ℝ)⁻¹)
    exact coordinate_eq_zero_of_cost_lt p hl
  obtain ⟨l, rfl, hl⟩ := exists_list_of_length_zero hx one_pos
  exact sum_eq_zero_of_cost_lt_one hl hg

instance : NormedAddCommGroup Carrier :=
  (weightedLength.addGroupNorm value (fun w ↦ (cost_pos w).le) neg_eq
    eq_zero_of_length_zero).toNormedAddCommGroup

/-- The distinguished generator has norm one. -/
@[simp] theorem norm_marker : ‖marker‖ = 1 :=
  le_antisymm (weightedLength.le_one value (fun w ↦ (cost_pos w).le) marker)
    (weightedLength.lower value cost le_rfl one_le_cost_of_sum_marker)

/-- A single pattern represents an element of norm bounded by its cost. -/
theorem norm_value_le (w : Pattern) : ‖value w‖ ≤ cost w :=
  weightedLength.le_generator value (fun w ↦ (cost_pos w).le) w

end TopologyByExample.Banach.BooleanGrid
