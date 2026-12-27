/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Stairs
public import Mathlib.Order.Lattice.Nat

/-!
# First arrival times in the matching

Each side of a finite staircase gives a clock advancing one tick at
a time, with pauses. The times of the first visits increase strictly.
These times will provide a change of parameter on each side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- Integer positions in a matching, advancing by zero or one per tick. -/
structure Clock (p : ℕ → ℕ) (m : ℕ) : Prop where
  /-- Initial position. -/
  zero : p 0 = 0
  /-- At most one advance at a tick. -/
  step : ∀ k, p k ≤ p (k + 1) ∧ p (k + 1) ≤ p k + 1
  /-- The specified end is attained. -/
  ends : ∃ k, p k = m

variable {A B : ℕ → ℝ} {i j m : ℕ} {p : ℕ → ℕ}

private def next (p : ℕ → ℕ) (n i k : ℕ) : ℕ := if k ≤ n then p k else i

private theorem clock_next (hp : Clock p i) {n a : ℕ} (he : p n = i)
    (ha : i ≤ a) (ha' : a ≤ i + 1) : Clock (next p n a) a := by
  refine ⟨by simp [next, hp.zero], fun k ↦ ?_, ⟨n + 1, by simp [next]⟩⟩
  unfold next
  split_ifs with hk hk' hk'
  · exact hp.step _
  · have : k = n := by omega
    rw [this, he]
    exact ⟨ha, ha'⟩
  · omega
  exact ⟨le_rfl, Nat.le_succ _⟩

private theorem clocks (h : Stairs A B m i j) :
    ∃ p q n, Clock p i ∧ Clock q j ∧ p n = i ∧ q n = j ∧
      ∀ k, p k ≤ m → q k ≤ m → A (p k) ≤ B (q k) := by
  induction h with
  | start h =>
    exact ⟨fun _ ↦ 0, fun _ ↦ 0, 0, ⟨rfl, fun _ ↦ by simp, 0, rfl⟩,
      ⟨rfl, fun _ ↦ by simp, 0, rfl⟩, rfl, rfl, fun _ _ _ ↦ h⟩
  | @advanceL i j _ hstep ih =>
    obtain ⟨p, q, n, hp, hq, he, he', hv⟩ := ih
    refine ⟨next p n (i + 1), next q n j, n + 1,
      clock_next hp he i.le_succ le_rfl, clock_next hq he' le_rfl j.le_succ,
      by simp [next], by simp [next], fun k ↦ ?_⟩
    unfold next
    split
    · exact hv _
    exact hstep
  | @advanceR i j _ hstep ih =>
    obtain ⟨p, q, n, hp, hq, he, he', hv⟩ := ih
    refine ⟨next p n i, next q n (j + 1), n + 1,
      clock_next hp he le_rfl i.le_succ, clock_next hq he' j.le_succ le_rfl,
      by simp [next], by simp [next], fun k ↦ ?_⟩
    unfold next
    split
    · exact hv _
    exact hstep

/-- Simultaneous clocks for two ordered paths. -/
theorem matching (ho : Ordered A B) (h₀ : A 0 ≤ B 0) (m : ℕ) :
    ∃ p q, Clock p (m + 1) ∧ Clock q (m + 1) ∧
      ∀ k, p k ≤ m → q k ≤ m → A (p k) ≤ B (q k) := by
  obtain ⟨p, q, _, hp, hq, _, _, h⟩ := clocks (Stairs.complete ho h₀ m)
  exact ⟨p, q, hp, hq, h⟩

/-- The first tick at or beyond a position, extended past the end at
a rate of one tick per position. -/
def time (p : ℕ → ℕ) (m i : ℕ) := sInf {n | min i m ≤ p n} + (i - m)

namespace Clock

theorem mono (hp : Clock p m) : Monotone p := monotone_nat_of_le_succ fun _ ↦ (hp.step _).1

theorem reached (hp : Clock p m) (hi : i ≤ m) (k : ℕ) :
    time p m i ≤ k ↔ i ≤ p k := by
  have he : {n | i ≤ p n}.Nonempty := by
    obtain ⟨n, hn⟩ := hp.ends
    exact ⟨n, by change i ≤ p n; omega⟩
  simp only [time, min_eq_left hi, Nat.sub_eq_zero_of_le hi, add_zero]
  exact ⟨fun h ↦ le_trans (show i ≤ p (sInf {n | i ≤ p n}) from Nat.sInf_mem he) (hp.mono h),
    fun h ↦ Nat.sInf_le h⟩

theorem time_zero (hp : Clock p m) : time p m 0 = 0 :=
  Nat.eq_zero_of_le_zero ((hp.reached (Nat.zero_le m) 0).mpr (Nat.zero_le _))

theorem at_time (hp : Clock p m) (hi : i ≤ m) : p (time p m i) = i := by
  have he := (hp.reached hi _).mp (le_refl (time p m i))
  cases ht : time p m i with
  | zero => rw [ht, hp.zero] at he; rw [hp.zero]; omega
  | succ n =>
    have hlt : ¬ i ≤ p n := fun h ↦ (show ¬ time p m i ≤ n by omega) ((hp.reached hi n).mpr h)
    have := hp.step n
    rw [ht] at he
    omega

theorem time_mono (hp : Clock p m) : StrictMono (time p m) := by
  apply strictMono_nat_of_lt_succ
  intro i
  rcases lt_or_ge i m with hi | hi
  · by_contra! h
    have := hp.mono h
    rw [hp.at_time hi, hp.at_time hi.le] at this
    omega
  simp only [time, min_eq_right hi, min_eq_right (Nat.le_succ_of_le hi)]
  omega

end Clock

end TopologyByExample.Accessible
