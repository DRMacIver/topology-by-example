/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.FirstCircle
import Mathlib.Data.Nat.Nth
import Mathlib.Tactic.Linarith

/-!
# Ordering the shared intervals of the second circle

Each half of a junction interval has length one in strip coordinates.
Enumerate their upper endpoints in increasing order, skipping any gaps
in the numbering of the junctions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

/-- All upper endpoints of shared intervals in the real chart. -/
def codes : ℕ → Prop :=
  fun j ↦ ∃ q : T.leaf × T.leaf, j = 8 * number q ∨ j = 8 * number q + 1

/-- The ordered upper endpoints. -/
def code (n : ℕ) := Nat.nth (codes T) n

/-- The centre of the nth shared interval. -/
def mark (n : ℕ) := (code T n : ℝ) - 1 / 2

variable [Infinite T.leaf]

theorem codes_infinite : (Set.ofPred (codes T)).Infinite := by
  have hi : Injective (fun q : T.leaf × T.leaf ↦ 8 * number q) := by
    intro q r he
    apply number_injective
    change 8 * number q = 8 * number r at he
    omega
  exact (infinite_range_of_injective hi).mono (by rintro _ ⟨q, rfl⟩; exact ⟨q, .inl rfl⟩)

theorem code_mem (n : ℕ) : codes T (code T n) :=
  Nat.nth_mem_of_infinite (codes_infinite T) n

theorem strict_code : StrictMono (code T) := Nat.nth_strictMono (codes_infinite T)

theorem separated {m n : ℕ} (h : m < n) : mark T m + 1 ≤ mark T n := by
  have hh : (code T m : ℝ) + 1 ≤ code T n := by exact_mod_cast strict_code T h
  unfold mark
  linarith

theorem strict_mark : StrictMono (mark T) := by
  intro i j h
  exact lt_of_lt_of_le (lt_add_of_pos_right _ zero_lt_one) (separated T h)

theorem crosses (x : ℝ) : ∃ n, x < mark T n := by
  obtain ⟨n, hn⟩ := exists_nat_gt (x + 1 / 2)
  have ha : (n : ℝ) ≤ code T n := by exact_mod_cast (strict_code T).id_le n
  exact ⟨n, by unfold mark; linarith⟩

theorem gap {x : ℝ} (h : mark T 0 < x) :
    ∃ n, mark T n ≤ x ∧ x < mark T (n + 1) := by
  have aux : ∃ n, x < mark T (n + 1) := by
    obtain ⟨n, hn⟩ := crosses T x
    exact ⟨n, hn.trans ((strict_mark T) (Nat.lt_succ_self n))⟩
  refine ⟨Nat.find aux, ?_, Nat.find_spec aux⟩
  cases e : Nat.find aux with
  | zero => exact h.le
  | succ n =>
    have hn : n < Nat.find aux := by rw [e]; exact Nat.lt_succ_self _
    exact le_of_not_gt (Nat.find_min aux hn)

end Bands

end TopologyByExample.HalfLineBridges
