/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Seminorm

/-!
# Capped weighted word lengths

Assign nonnegative lengths to selected elements of an additive group.
The infimum of total lengths of words representing a given element,
capped at one, is subadditive. In a Boolean group it is automatically
symmetric. A positive lower bound at each nonzero element then gives
an invariant metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach

variable {G A : Type*} [AddGroup G] (v : A → G) (c : A → ℝ)

/-- The available costs of writing a group element as a finite sum,
with the additional cost one available at every element. -/
def wordCosts (x : G) : Set ℝ :=
  insert 1 {r | ∃ l : List A, (l.map v).sum = x ∧ (l.map c).sum = r}

/-- A weighted word length with values capped at one. -/
def weightedLength (x : G) : ℝ := sInf (wordCosts v c x)

namespace weightedLength

/-- Lower bounds for all representations give a lower bound on the infimum. -/
theorem lower {x : G} {r : ℝ} (hr : r ≤ 1)
    (h : ∀ l : List A, (l.map v).sum = x → r ≤ (l.map c).sum) :
    r ≤ weightedLength v c x := by
  refine le_csInf ⟨1, Set.mem_insert _ _⟩ ?_
  rintro _ (rfl | ⟨l, hl, rfl⟩)
  · exact hr
  · exact h l hl

variable {c} (hc : ∀ a, 0 ≤ c a)

include hc

theorem cost_nonneg (l : List A) : 0 ≤ (l.map c).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simpa only [List.map_cons, List.sum_cons] using add_nonneg (hc a) ih

theorem bddBelow (x : G) : BddBelow (wordCosts v c x) := by
  refine ⟨0, ?_⟩
  rintro _ (rfl | ⟨l, -, rfl⟩)
  · exact zero_le_one
  · exact cost_nonneg hc l

theorem nonneg (x : G) : 0 ≤ weightedLength v c x :=
  lower v c zero_le_one fun l _ ↦ cost_nonneg hc l

theorem le_one (x : G) : weightedLength v c x ≤ 1 :=
  csInf_le (bddBelow v hc x) (Set.mem_insert _ _)

theorem le_cost (l : List A) : weightedLength v c (l.map v).sum ≤ (l.map c).sum :=
  csInf_le (bddBelow v hc _) (Set.mem_insert_of_mem _ ⟨l, rfl, rfl⟩)

theorem le_generator (a : A) : weightedLength v c (v a) ≤ c a := by
  simpa using le_cost v hc [a]

theorem zero : weightedLength v c 0 = 0 := by
  exact le_antisymm (by simpa using le_cost v hc []) (nonneg v hc _)

theorem add_le (x y : G) :
    weightedLength v c (x + y) ≤ weightedLength v c x + weightedLength v c y := by
  rw [← sub_le_iff_le_add]
  apply lower v c ((sub_le_self _ (nonneg v hc y)).trans (le_one v hc _))
  intro l hl
  rw [sub_le_iff_le_add, add_comm, ← sub_le_iff_le_add]
  have hpos := cost_nonneg hc l
  apply lower v c ((sub_le_self _ hpos).trans (le_one v hc _))
  intro m hm
  rw [sub_le_iff_le_add, add_comm]
  simpa only [List.map_append, List.sum_append, hl, hm] using le_cost v hc (l ++ m)

/-- Separation is enough to turn this length on a Boolean group into a norm. -/
def addGroupNorm (hn : ∀ x : G, -x = x)
    (h : ∀ x : G, weightedLength v c x = 0 → x = 0) : AddGroupNorm G where
  toFun := weightedLength v c
  map_zero' := zero v hc
  add_le' := add_le v hc
  neg' x := by rw [hn]
  eq_zero_of_map_eq_zero' := h

end weightedLength

end TopologyByExample.Banach
