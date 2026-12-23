/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Numbers
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Dyadic roots of the alphabet sizes

At place `j` the numbers of columns are powers of two with highly divisible
exponents. This gives exact integral roots, each eventually larger than the number
of colours available for recording earlier decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open CreatureQSet Filter

/-- The approximate `2^d`-th root of the number of columns. -/
def w (d j : ℕ) := 2 ^ (Num.k j / 2 ^ d)

/-- The size reserved for the group coding all the signs at place `j`. -/
def volume (q j : ℕ) := Num.P j ^ (4 * q + 2)

theorem w_pos (d j : ℕ) : 0 < w d j := Nat.two_pow_pos _

theorem w_zero (j : ℕ) : w 0 j = Num.P j := by simp [w, Num.P]

theorem w_one (j : ℕ) : w 1 j = Num.s j := by simp [w, Num.s]

theorem w_two (j : ℕ) : w 2 j = Num.s' j := rfl

theorem w_anti {d e : ℕ} (h : d ≤ e) (j : ℕ) : w e j ≤ w d j :=
  Nat.pow_le_pow_right two_pos (Nat.div_le_div_left (Nat.pow_le_pow_right two_pos h)
    (Nat.two_pow_pos _))

private theorem height_le (j : ℕ) : j + Num.C j ≤ height j (Num.prev j) := by
  have h := Num.add_two_le_C j
  have hl := Nat.lt_two_pow_self (n := 8 * (Num.C j + Num.m j) + 16)
  change _ ≤ 2 ^ (8 * (Num.C j + Num.m j) + 16)
  omega

private theorem log_root {j d : ℕ} (hd : d ≤ j) :
    Num.k j / 2 ^ d = 2 ^ (height j (Num.prev j) - d) := by
  rw [Num.k_eq, eq_comm, ← Nat.mul_div_cancel (2 ^ (height j (Num.prev j) - d))
    (Nat.two_pow_pos d), ← pow_add]
  have h := height_le j
  rw [Nat.sub_add_cancel (by omega)]

theorem w_pow {e j : ℕ} (d : ℕ) (he : e + d ≤ j) :
    w (e + d) j ^ (2 ^ d) = w e j := by
  unfold w
  rw [← pow_mul, log_root he, log_root (by omega : e ≤ j), ← pow_add]
  have h := height_le j
  congr 2
  omega

theorem w_sq {d j : ℕ} (hd : d + 1 ≤ j) : w (d + 1) j * w (d + 1) j = w d j := by
  simpa [sq] using w_pow 1 hd

theorem w_root {d j : ℕ} (hd : d ≤ j) : w d j ^ (2 ^ d) = Num.P j := by
  simpa [w_zero] using w_pow d (by simpa : 0 + d ≤ j)

theorem colours_le {d j : ℕ} (hd : d ≤ j) : Num.C j ≤ w d j := by
  unfold w
  rw [log_root hd]
  have hh := height_le j
  exact Nat.lt_two_pow_self.le.trans (Nat.pow_le_pow_right two_pos
    ((show Num.C j ≤ height j (Num.prev j) - d by omega).trans Nat.lt_two_pow_self.le))

theorem add_two_le_w {d j : ℕ} (hd : d ≤ j) : j + 2 ≤ w d j :=
  (Num.add_two_le_C j).trans (colours_le hd)

theorem w_tendsto (d : ℕ) : Tendsto (w d) atTop atTop := by
  refine tendsto_atTop.2 fun a ↦ eventually_atTop.2 ⟨max d a, fun j hj ↦ ?_⟩
  exact (le_max_right d a).trans (hj.trans ((Nat.le_add_right _ _).trans
    (add_two_le_w ((le_max_left _ _).trans hj))))

theorem exception_bound {q j : ℕ} (hq : q ≤ j) (hj : 4 ≤ j) :
    q * w 4 j ≤ w 3 j := by
  have hh : q ≤ w 4 j := hq.trans ((Nat.le_add_right _ _).trans (add_two_le_w hj))
  exact (Nat.mul_le_mul_right _ hh).trans (w_sq (d := 3) hj).le

theorem volume_lt {q j : ℕ} :
    (Num.P j + 1) ^ q * (Num.P j + 1) ^ q < volume q j := by
  have hh : 2 ≤ Num.P j := by
    rw [← w_zero]
    exact le_trans (by omega) (add_two_le_w (Nat.zero_le j))
  calc
    _ ≤ (Num.P j ^ 2) ^ q * (Num.P j ^ 2) ^ q := by
      have : Num.P j + 1 ≤ Num.P j ^ 2 := by nlinarith
      exact Nat.mul_le_mul (Nat.pow_le_pow_left this _) (Nat.pow_le_pow_left this _)
    _ = Num.P j ^ (4 * q) := by rw [← pow_mul, ← pow_add]; congr 1; omega
    _ < _ := Nat.pow_lt_pow_right (by omega) (by omega)

theorem w_primrec : Primrec₂ w :=
  Num.primrec_two_pow (Primrec.nat_div.comp (Num.primrec_k'.comp .snd)
    (Num.primrec_two_pow .fst))

theorem volume_primrec : Primrec₂ volume :=
  Num.primrec_pow.comp ((Primrec.nat_iff.mpr Num.primrec_P).comp .snd)
    (Primrec.nat_add.comp (Primrec.nat_mul.comp (.const 4) .fst) (.const 2))

end TopologyByExample.Forcing.CaptureSmall
