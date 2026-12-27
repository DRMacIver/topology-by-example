/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Digits

/-!
# Perturbing one digit of a finite sequence

Turning on a single late digit cannot create a new admissible row at a
large index. That would take two even digits, one to mark the index and
a second one beyond the mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped OnePoint

/-- Turn on one digit of a binary sequence. -/
def turn (x : Bits) (n : ℕ) : Bits := fun k ↦ if k = n then true else x k

theorem turn_self (x : Bits) (n : ℕ) : turn x n n = true := by simp [turn]

theorem turn_eq {x : Bits} {n k : ℕ} (h : k ≠ n) : turn x n k = x k :=
  ite_eq_right h

theorem tendsto_turn (x : Bits) : Tendsto (turn x) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro i
  exact tendsto_const_nhds.congr' (by
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (turn_eq hn.ne).symm)

theorem finite_even {x : Bits} (hx : x ∉ frequent) :
    ∃ N, ∀ k ≥ N, x (2 * k) ≠ true := by
  unfold frequent future at hx
  simp only [mem_ofPred_eq] at hx
  push Not at hx
  exact hx

theorem turn_finite {x : Bits} (hx : x ∉ frequent) (n : ℕ) : turn x n ∉ frequent := by
  obtain ⟨N, hn⟩ := finite_even hx
  intro hf
  obtain ⟨k, hk, he⟩ := hf (N + n + 1)
  rw [turn_eq (by omega)] at he
  exact hn _ (by omega) he

theorem turn_even {x : Bits} (hx : x ∈ plane) (n : ℕ) : turn x (2 * n) ∈ plane := by
  intro k
  rw [turn_eq (by omega)]
  exact hx k

theorem turn_odd (x : Bits) (n : ℕ) : turn x (2 * n + 1) ∉ plane :=
  fun hx ↦ hx n (turn_self _ _)

/-- All positions still available after one change have a common bound. -/
theorem uniform_bound {x : Bits} (hx : x ∉ frequent) :
    ∃ N, ∀ n i, turn x n ∈ rows (i + 1) → i ≤ N := by
  obtain ⟨N, hn⟩ := finite_even hx
  refine ⟨N, fun n i hi ↦ ?_⟩
  by_contra! h
  cases i with
  | zero => exact (Nat.not_lt_zero _ h).elim
  | succ i =>
    obtain ⟨hm, j, hj, he⟩ := hi
    change turn x n (2 * i) = true at hm
    have ht : 2 * i = n := by
      by_contra hn'
      rw [turn_eq hn'] at hm
      exact hn i (by omega) hm
    rw [turn_eq (by omega)] at he
    exact hn j (by omega) he

end TopologyByExample.MichaelMaps
