/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceEncoding
import Mathlib.Tactic.Linarith

/-!
# The first differing digit controls distance

The size of the first discrepancy dominates the full tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {a b : Branch} {n : ℕ}

/-- First disagreement between two indicator sequences. -/
def First (a b : Branch) (n : ℕ) : Prop :=
  (∀ i < n, bits a i = bits b i) ∧ bits a n ≠ bits b n

theorem exists_first (h : a ≠ b) : ∃ n, First a b n := by
  have hx : ∃ i, bits a i ≠ bits b i := not_forall.mp fun h' ↦ h (bits_injective (funext h'))
  exact ⟨Nat.find hx, fun i hi ↦ by_contra fun h ↦
    hi.not_ge (Nat.find_min' hx h), Nat.find_spec hx⟩

theorem initial_diff (h : ∀ i < n, bits a i = bits b i) :
    (∑ i ∈ Finset.range n, (piece i a - piece i b)) = 0 := by
  refine Finset.sum_eq_zero fun i hi ↦ ?_
  simp only [piece, h i (Finset.mem_range.mp hi), sub_self]

theorem near (h : ∀ i < n, bits a i = bits b i) :
    |code a - code b| ≤ 2 * scale n := by
  simpa only [initial_diff h, sub_zero] using difference a b n

theorem First.lower (h : First a b n) : scale n / 2 ≤ |code a - code b| := by
  have he := difference a b (n + 1)
  rw [Finset.sum_range_succ, initial_diff h.1, zero_add, abs_le] at he
  have hd := scale_next n
  rcases h with ⟨_, h⟩
  unfold piece at he
  cases ha : bits a n <;> cases hb : bits b n <;> simp [ha, hb] at h he
  · linarith [neg_le_abs (code a - code b)]
  · linarith [le_abs_self (code a - code b)]

theorem code_injective : Injective code := by
  intro a b h
  by_contra hn
  obtain ⟨n, hs⟩ := exists_first hn
  have hu := hs.lower
  rw [h, sub_self, abs_zero] at hu
  linarith [scale_pos n]

end TopologyByExample.RankedTrace
