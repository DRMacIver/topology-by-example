/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.TreeCarrier
import Mathlib.Tactic.Abel

/-!
# Decomposing a word into its local contributions

Each term of a word is a pattern placed at a vertex. Keeping just
the patterns at a fixed vertex gives a list of no greater total cost.
The value at a child is the sum of the local flag there and the
corresponding grid coordinate of the parent's list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.BooleanGrid.Tree

/-- A generator from the grid at a specified vertex. -/
def term (a : Node × Pattern) : GroupSpace := place a.1 (value a.2)

/-- Cost is independent of the vertex. -/
def price (a : Node × Pattern) : ℝ := cost a.2

theorem price_pos (a : Node × Pattern) : 0 < price a := cost_pos _

/-- Keep only the patterns placed at the given vertex. -/
def layer (t : Node) : List (Node × Pattern) → List Pattern
  | [] => []
  | (u, w) :: l => if t = u then w :: layer t l else layer t l

/-- The element of the local group represented by a layer. -/
def subtotal (t : Node) (l : List (Node × Pattern)) : Carrier :=
  ((layer t l).map value).sum

@[simp] theorem subtotal_nil (t : Node) : subtotal t [] = 0 := rfl

theorem subtotal_cons (t u : Node) (w : Pattern) (l : List (Node × Pattern)) :
    subtotal t ((u, w) :: l) = (if t = u then value w else 0) + subtotal t l := by
  by_cases h : t = u <;> simp [subtotal, layer, h]

theorem subtotal_eq_zero_of_notMem {t : Node} {l : List (Node × Pattern)}
    (h : t ∉ l.map Prod.fst) : subtotal t l = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    obtain ⟨u, w⟩ := a
    simp only [List.map_cons, List.mem_cons, not_or] at h
    rw [subtotal_cons, ite_eq_right h.1, ih h.2, zero_add]

/-- Every local list has cost at most the cost of the full list. -/
theorem cost_layer_le (t : Node) (l : List (Node × Pattern)) :
    ((layer t l).map cost).sum ≤ (l.map price).sum := by
  induction l with
  | nil => exact le_rfl
  | cons a l ih =>
    obtain ⟨u, w⟩ := a
    rw [List.map_cons, List.sum_cons, layer]
    split
    · rw [List.map_cons, List.sum_cons]
      exact add_le_add le_rfl ih
    · exact ih.trans (le_add_of_nonneg_left (price_pos _).le)

/-- The root has just its flag contribution. -/
theorem coords_nil (l : List (Node × Pattern)) :
    coords (l.map term).sum [] = flag (subtotal [] l) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨u, w⟩ := a
    rw [List.map_cons, List.sum_cons, coords_add, Finsupp.add_apply, ih, subtotal_cons,
      map_add, term, coords_place_nil]
    simp [apply_ite flag]

/-- Each child has contributions from its own layer and that of its parent. -/
theorem coords_cons (p : ℕ × ℕ × ℕ) (t : Node) (l : List (Node × Pattern)) :
    coords (l.map term).sum (p :: t) =
      flag (subtotal (p :: t) l) + coordinate p (subtotal t l) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨u, w⟩ := a
    rw [List.map_cons, List.sum_cons, coords_add, Finsupp.add_apply, ih, subtotal_cons,
      subtotal_cons, map_add, map_add, term, coords_place_cons]
    simp only [apply_ite flag, apply_ite (coordinate p), map_zero]
    abel

end TopologyByExample.Banach.BooleanGrid.Tree
