/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.WeightedLength
public import Mathlib.Order.Antichain
public import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Positivity

/-!
# Low-cost lists of chains and antichains

At level m a pattern costs 1/(m+1). For any list of total cost below
one, some row among the first (m+1)² rows contains no intersection
between a listed chain and a listed antichain at that level. Each pair
can meet at most once and there are fewer than (m+1)² pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.BooleanGrid

/-- A marked chain on the grid, or an unmarked antichain. Each marked chain
has exactly one point in each of the first (level+1)² rows. -/
structure Pattern where
  /-- The grid containing the pattern. -/
  level : ℕ
  /-- The points of the pattern. -/
  points : Finset (ℕ × ℕ)
  /-- Whether the chain condition is imposed. -/
  marked : Bool
  /-- Marked patterns are chains. -/
  chain : marked = true → IsChain (· ≤ ·) (points : Set (ℕ × ℕ))
  /-- Marked patterns meet the specified rows exactly once. -/
  full : marked = true → ∀ i < (level + 1) ^ 2, ∃! j, (i, j) ∈ points
  /-- Unmarked patterns are antichains. -/
  antichain : marked = false → IsAntichain (· ≤ ·) (points : Set (ℕ × ℕ))
  deriving DecidableEq

/-- The cost of one pattern. -/
def cost (w : Pattern) : ℝ := ((w.level + 1 : ℕ) : ℝ)⁻¹

theorem cost_pos (w : Pattern) : 0 < cost w := by unfold cost; positivity

/-- The distinct patterns at a given level. -/
def atLevel (l : List Pattern) (m : ℕ) : Finset Pattern :=
  l.toFinset.filter (fun w ↦ w.level = m)

@[simp] theorem mem_atLevel {w : Pattern} {l : List Pattern} {m : ℕ} :
    w ∈ atLevel l m ↔ w ∈ l ∧ w.level = m := by simp [atLevel]

theorem card_atLevel_le (l : List Pattern) (m : ℕ) :
    ((atLevel l m).card : ℝ) ≤ (l.map cost).sum * ((m + 1 : ℕ) : ℝ) := by
  induction l with
  | nil => simp [atLevel]
  | cons w l ih =>
    rw [List.map_cons, List.sum_cons, add_mul]
    by_cases h : w.level = m
    · have he : atLevel (w :: l) m = insert w (atLevel l m) := by
        simp [atLevel, Finset.filter_insert, h]
      rw [he, cost, h, inv_mul_cancel₀ (by positivity), add_comm]
      exact (show ((insert w (atLevel l m)).card : ℝ) ≤ ((atLevel l m).card : ℝ) + 1 by
        exact_mod_cast Finset.card_insert_le _ _).trans (add_le_add_left ih _)
    · have he : atLevel (w :: l) m = atLevel l m := by simp [atLevel, Finset.filter_insert, h]
      rw [he]
      exact ih.trans (le_add_of_nonneg_left (mul_nonneg (cost_pos w).le (by positivity)))

/-- A list of total cost below one has fewer than m+1 patterns at level m. -/
theorem card_atLevel_lt {l : List Pattern} (hl : (l.map cost).sum < 1) (m : ℕ) :
    (atLevel l m).card < m + 1 := by
  have h := (card_atLevel_le l m).trans_lt
    (mul_lt_of_lt_one_left (by positivity : 0 < ((m + 1 : ℕ) : ℝ)) hl)
  exact_mod_cast h

/-- One of the first k² rows contains no intersection between a listed marked
chain and a listed unmarked antichain. -/
theorem exists_disjoint_row (s : Finset Pattern) {k : ℕ} (hk : s.card < k) :
    ∃ i < k ^ 2, ∀ w ∈ s, w.marked = true → ∀ v ∈ s, v.marked = false →
      ∀ j, (i, j) ∈ w.points → (i, j) ∉ v.points := by
  by_contra! h
  choose w hw hw' v hv hv' j hj hj' using fun i : Fin (k ^ 2) ↦ h i i.isLt
  let f (i : Fin (k ^ 2)) : s × s := (⟨w i, hw i⟩, ⟨v i, hv i⟩)
  have hi : Function.Injective f := by
    intro a b hab
    have hwab : w a = w b := congrArg (fun p : s × s ↦ p.1.val) hab
    have hvab : v a = v b := congrArg (fun p : s × s ↦ p.2.val) hab
    have hs := inter_subsingleton_of_isChain_of_isAntichain
      ((w a).chain (hw' a)) ((v a).antichain (hv' a))
    have he : (a.val, j a) = (b.val, j b) := hs ⟨hj a, hj' a⟩
      ⟨by rw [hwab]; exact hj b, by rw [hvab]; exact hj' b⟩
    exact Fin.ext (congrArg Prod.fst he)
  have hc := Fintype.card_le_of_injective f hi
  rw [Fintype.card_fin, Fintype.card_prod, Fintype.card_coe, ← sq] at hc
  exact (Nat.pow_lt_pow_left hk (by decide : 2 ≠ 0)).not_ge hc

end TopologyByExample.Banach.BooleanGrid
