/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Numbers
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Numerical estimates

The numbers `Num.k j` grow so fast that iterated exponentials of `Num.prev b + b + 1` of a fixed
height are, for large `b`, much smaller than `Num.k b`. We bound the size of the systems which are
used to merge two families of finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.FiniteNorm

open CreatureQSet

/-- The number of colours allowed at the base `b`: an iterated exponential of the logarithm of the
number of points at the previous place. -/
def base (m b : ℕ) : ℕ := tower m (Num.prev b + b + 1)

/-- The number of members of a system of rank `r` with the base `b`. -/
def size (r b : ℕ) : ℕ :=
  r.rec 2 fun r L ↦ (base r b + 1) ^ (base r b * base r b * L)

/-- Iterated exponentials of iterated exponentials. -/
theorem tower_tower (a b p : ℕ) : tower a (tower b p) = tower (a + b) p := by
  induction a with
  | zero => rw [Nat.zero_add]; rfl
  | succ a ih =>
    rw [Nat.succ_add]
    exact congrArg (2 ^ ·) ih

/-- Fourth powers are smaller than double exponentials. -/
theorem pow_four_le (x : ℕ) : x ^ 4 ≤ 2 ^ 2 ^ x := by
  rcases Nat.lt_or_ge x 4 with h | h
  · interval_cases x <;> norm_num
  have h1 : 4 * x ≤ 2 ^ x := by
    induction x, h using Nat.le_induction with
    | base => norm_num
    | succ n hn ih => rw [pow_succ]; omega
  calc x ^ 4 ≤ (2 ^ x) ^ 4 := Nat.pow_le_pow_left Nat.lt_two_pow_self.le 4
    _ = 2 ^ (4 * x) := by rw [← pow_mul, mul_comm]
    _ ≤ _ := Nat.pow_le_pow_right two_pos h1

/-- The number of functions with values below `x` on a set of size at most `x * x`. -/
theorem pow_le_tower_three {x n : ℕ} (hn : n ≤ x * x * x) :
    (x + 1) ^ n ≤ tower 3 x :=
  calc (x + 1) ^ n ≤ (2 ^ x) ^ (x * x * x) :=
        (Nat.pow_le_pow_left Nat.lt_two_pow_self n).trans
          (Nat.pow_le_pow_right (Nat.two_pow_pos x) hn)
    _ = 2 ^ x ^ 4 := by rw [← pow_mul]; congr 1; ring
    _ ≤ _ := Nat.pow_le_pow_right two_pos (pow_four_le x)

/-- The logarithms of the numbers of points increase. -/
theorem k_mono : Monotone Num.k := fun _ _ h ↦
  (Nat.pow_le_pow_iff_right (by norm_num)).mp (Num.P_mono h)

/-- The logarithm at an earlier place is at most the one at the previous place. -/
theorem k_le_prev {i j : ℕ} (h : i < j) : Num.k i ≤ Num.prev j := by
  obtain ⟨l, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
  exact k_mono (by omega)

/-- The logarithms at the previous place increase. -/
theorem prev_mono : Monotone Num.prev := fun i j h ↦ by
  cases i with
  | zero => exact Nat.zero_le _
  | succ i => exact k_le_prev h

/-- The numbers of colours increase. -/
theorem base_mono (m : ℕ) : Monotone (base m) := fun _ _ h ↦
  tower_mono_right m (by have := prev_mono h; omega)

/-- The number of colours exceeds the base. -/
theorem lt_base (m b : ℕ) : b < base m b :=
  (by omega : b < Num.prev b + b + 1).trans_le (le_tower m _)

/-- The number of colours increases with the height. -/
theorem base_mono_left {m n : ℕ} (h : m ≤ n) (b : ℕ) : base m b ≤ base n b := tower_mono_left h _

/-- The number of patterns is at most the logarithm of the number of points. -/
theorem m_le_k (j : ℕ) : Num.m j ≤ Num.k j := by
  have h : Num.k j = 2 ^ 2 ^ (8 * (Num.C j + Num.m j) + 16) := Num.k_eq j
  have h1 := (Nat.lt_two_pow_self (n := 8 * (Num.C j + Num.m j) + 16)).trans Nat.lt_two_pow_self
  omega

/-- The place is at most the logarithm of the number of points. -/
theorem lt_k (j : ℕ) : j < Num.k j := by
  have h : Num.k j = 2 ^ 2 ^ (8 * (Num.C j + Num.m j) + 16) := Num.k_eq j
  have h1 := (Nat.lt_two_pow_self (n := 8 * (Num.C j + Num.m j) + 16)).trans Nat.lt_two_pow_self
  have := Num.add_two_le_C j
  omega

/-- The numbers of colours of the parameters increase. -/
theorem C_mono : Monotone Num.C := fun _ _ h ↦
  (tower_mono_left h _).trans (tower_mono_right _
    (by have := Nat.pow_le_pow_right two_pos (prev_mono h); omega))

/-- Systems have at least two members. -/
theorem two_le_size (r b : ℕ) : 2 ≤ size r b := by
  induction r with
  | zero => exact le_rfl
  | succ r ih =>
    have h := lt_base r b
    have h0 : 0 < base r b := by omega
    have h1 : 0 < size r b := by omega
    exact (by omega : 2 ≤ base r b + 1).trans
      (Nat.le_self_pow (Nat.mul_pos (Nat.mul_pos h0 h0) h1).ne' _)

/-- The sizes of systems are bounded by iterated exponentials. -/
theorem size_le (r b : ℕ) : size r b ≤ base (4 * r + 1) b := by
  induction r with
  | zero => exact Nat.pow_le_pow_right (n := 2) (i := 1) two_pos (Nat.le_add_left 1 _)
  | succ r ih =>
    have h1 := base_mono_left (show r ≤ 4 * r + 1 by omega) b
    have h2 := lt_base (4 * r + 1) b
    calc size (r + 1) b = (base r b + 1) ^ (base r b * base r b * size r b) := rfl
      _ ≤ (base (4 * r + 1) b + 1) ^ (base r b * base r b * size r b) :=
          Nat.pow_le_pow_left (by omega) _
      _ ≤ tower 3 (base (4 * r + 1) b) :=
          pow_le_tower_three (Nat.mul_le_mul (Nat.mul_le_mul h1 h1) ih)
      _ = base (3 + (4 * r + 1)) b := tower_tower _ _ _
      _ ≤ _ := base_mono_left (by omega) b

/-- Powers of the sizes of systems are smaller than the numbers of points. -/
theorem size_pow_le {r b j : ℕ} (hb : 6 * r + 6 ≤ b) (hj : b ≤ j) :
    (size r b ^ 2 * (j + 1)) ^ (2 * r + 2) ≤ Num.P j := by
  have h1 : size r b ≤ Num.C j :=
    calc size r b ≤ base (4 * r + 1) b := size_le r b
      _ ≤ base b b := base_mono_left (by omega) b
      _ ≤ Num.C b := tower_mono_right b
          (by have := Nat.lt_two_pow_self (n := Num.prev b); omega)
      _ ≤ _ := C_mono hj
  have h2 := Num.add_two_le_C j
  calc _ ≤ (Num.C j ^ 2 * Num.C j) ^ (2 * r + 2) :=
        Nat.pow_le_pow_left (Nat.mul_le_mul (Nat.pow_le_pow_left h1 2) (by omega)) _
    _ = Num.C j ^ (6 * r + 6) := by rw [← pow_succ, ← pow_mul]; congr 1; ring
    _ ≤ Num.m j := Nat.pow_le_pow_right (by omega) (by omega)
    _ ≤ Num.k j := m_le_k j
    _ ≤ _ := Nat.lt_two_pow_self.le

end TopologyByExample.Forcing.FiniteNorm
