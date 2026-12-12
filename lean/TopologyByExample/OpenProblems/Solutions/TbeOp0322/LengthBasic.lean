/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Escape

/-!
# The length of a product with prescribed letter costs

Take the infimum of the costs of all words representing a given element.
This is subadditive by concatenation and symmetric when the costs are symmetric.
We impose no uniform lower bound or regularity assumption on the costs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {G : Type} [Group G]

/-- All attainable costs of a word representing one element. -/
def wordCosts (c : G → ℝ) (x : G) : Set ℝ :=
  {r | ∃ l : List G, l.prod = x ∧ (l.map c).sum = r}

/-- The infimal total cost of a word representing the given group element. -/
noncomputable def wordNorm (c : G → ℝ) (x : G) : ℝ := sInf (wordCosts c x)

variable {c : G → ℝ}

private theorem costs_nonempty (c : G → ℝ) (x : G) : (wordCosts c x).Nonempty :=
  ⟨_, [x], by simp, rfl⟩

/-- Lower bounds for word length can be checked on each word. -/
theorem le_wordNorm {x : G} {r : ℝ}
    (h : ∀ l : List G, l.prod = x → r ≤ (l.map c).sum) : r ≤ wordNorm c x := by
  apply le_csInf (costs_nonempty c x)
  rintro _ ⟨l, he, rfl⟩
  exact h l he

variable (h : ∀ x, 0 ≤ c x)

include h

private theorem costs_nonneg (x : G) : 0 ∈ lowerBounds (wordCosts c x) := by
  rintro _ ⟨l, _, rfl⟩
  apply List.sum_nonneg
  intro t ht
  obtain ⟨y, _, rfl⟩ := List.mem_map.mp ht
  exact h y

/-- Word length is nonnegative for nonnegative costs. -/
theorem wordNorm_nonneg (x : G) : 0 ≤ wordNorm c x :=
  le_csInf (costs_nonempty c x) (fun _ ha ↦ costs_nonneg h x ha)

/-- Length does not exceed the cost of a representative word. -/
theorem wordNorm_le_list (l : List G) : wordNorm c l.prod ≤ (l.map c).sum :=
  csInf_le (show BddBelow (wordCosts c l.prod) from ⟨0, costs_nonneg h _⟩) ⟨l, rfl, rfl⟩

/-- Length does not exceed the cost of a single letter. -/
theorem wordNorm_le (x : G) : wordNorm c x ≤ c x := by
  simpa using wordNorm_le_list h [x]

/-- The empty word has zero cost. -/
theorem wordNorm_one : wordNorm c 1 = 0 :=
  le_antisymm (by simpa using wordNorm_le_list h []) (wordNorm_nonneg h 1)

/-- Invert the letters of a word and reverse their order. -/
theorem wordNorm_inv (hs : ∀ x, c x⁻¹ = c x) (x : G) :
    wordNorm c x⁻¹ = wordNorm c x := by
  have hi (y : G) : wordNorm c y⁻¹ ≤ wordNorm c y := by
    apply le_wordNorm
    rintro l rfl
    rw [List.prod_inv_reverse]
    apply (wordNorm_le_list h _).trans
    simp [List.map_reverse, List.map_map, comp_def, hs]
  exact le_antisymm (hi x) (by simpa using hi x⁻¹)

/-- Concatenation gives subadditivity. -/
theorem wordNorm_mul (x y : G) : wordNorm c (x * y) ≤ wordNorm c x + wordNorm c y := by
  rw [← sub_le_iff_le_add]
  apply le_wordNorm
  rintro l rfl
  rw [sub_le_iff_le_add, add_comm, ← sub_le_iff_le_add]
  apply le_wordNorm
  rintro k rfl
  rw [sub_le_iff_le_add, add_comm, ← List.prod_append]
  simpa using wordNorm_le_list h (l ++ k)

omit h in
/-- Any strict upper bound can be attained by a representative word. -/
theorem exists_list_of_wordNorm_lt {x : G} {r : ℝ} (he : wordNorm c x < r) :
    ∃ l : List G, l.prod = x ∧ (l.map c).sum < r := by
  obtain ⟨_, ⟨l, hl, rfl⟩, hlt⟩ := exists_lt_of_csInf_lt (costs_nonempty c x) he
  exact ⟨l, hl, hlt⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
