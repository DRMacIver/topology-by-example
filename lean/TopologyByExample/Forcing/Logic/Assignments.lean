/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Realize

/-!
# Values of an assignment

A property of the empty set and of all members of a list holds for all values of the assignment
given by the list. If all values of an assignment belong to a set, then so do the values after an
element of the set is put in front.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- A property of the empty set and of the members of a list holds for all values of the assignment
given by the list. -/
theorem envOfList_property {R : ZFSet.{u} → Prop} {l : List ZFSet.{u}} (hl : ∀ x ∈ l, R x)
    (h0 : R ∅) (i : ℕ) : R (envOfList l i) := by
  unfold envOfList
  by_cases hi : i < l.length
  · simp only [List.getD, hi, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hi)]
  · simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hi), Option.getD_none] using h0

/-- The values of an assignment stay in a class if a member of the class is put in front. -/
theorem envCons_mem {M : Set ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} {x : ZFSet.{u}} (hx : x ∈ M)
    (hρ : ∀ n, ρ n ∈ M) : ∀ n, envCons x ρ n ∈ M
  | 0 => hx
  | n + 1 => hρ n

end TopologyByExample.Forcing
