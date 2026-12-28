/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.CircleDegree

/-!
# Ordered fibres of power maps

Index roots by fractions of a turn. A choice of sign orders the roots
in either direction, so a signed unit step visits every spoke.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

theorem wind_add (p : ℕ) (x y : Turn) : wind p (x + y) = wind p x + wind p y :=
  nsmul_add x y p

theorem wind_sub (p : ℕ) (x y : Turn) : wind p (x - y) = wind p x - wind p y :=
  nsmul_sub x y p

theorem wind_neg (p : ℕ) (x : Turn) : wind p (-x) = -wind p x := by
  rw [← zero_sub, wind_sub, wind_zero, zero_sub]

/-- An offset in turns, positive or negative. -/
def step (p : ℕ) (q : ℤ) : C(ℝ, Turn) := ⟨fun t ↦ wrap (q * t / p), by fun_prop⟩

@[simp] theorem step_zero (p : ℕ) (q : ℤ) : step p q 0 = 0 := by simp [step]

theorem step_add (p : ℕ) (q : ℤ) (s t : ℝ) : step p q (s + t) = step p q s + step p q t := by
  simp only [step, ContinuousMap.coe_mk, mul_add, add_div, wrap_add]

theorem wind_step {p : ℕ} (hp : 0 < p) (q : ℤ) (t : ℝ) :
    wind p (step p q t) = wrap (q * t) := by
  change wind p (wrap _) = _
  rw [wind_wrap, mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hp.ne')]

theorem wind_step_nat {p : ℕ} (hp : 0 < p) (q : ℤ) (j : ℕ) :
    wind p (step p q j) = 0 := by
  rw [wind_step hp, ← Int.cast_natCast, ← Int.cast_mul, wrap_int]

theorem step_pos {p : ℕ} (j : Fin p) : step p 1 j.val = wrap (j.val / (p : ℝ)) := by
  simp [step]

theorem step_neg {p : ℕ} (j : Fin p) : step p (-1) j.val = -step p 1 j.val := by
  simp [step, neg_div]

theorem step_injective {p : ℕ} {q : ℤ} (hq : q = 1 ∨ q = -1) :
    Injective fun j : Fin p ↦ step p q j.val := by
  have h : 0 < p → ∀ j : Fin p, (j.val : ℝ) / p ∈ Ico (0 : ℝ) 1 := by
    intro hp j
    exact ⟨by positivity, (div_lt_one (by positivity : 0 < (p : ℝ))).mpr
      (by exact_mod_cast j.isLt)⟩
  intro i j he
  have hp : 0 < p := Nat.zero_lt_of_lt i.isLt
  have he' : step p 1 i.val = step p 1 j.val := by
    rcases hq with rfl | rfl
    · exact he
    exact neg_injective ((step_neg i).symm.trans (he.trans (step_neg j)))
  rw [step_pos, step_pos] at he'
  have ht := (div_left_inj₀ (by positivity : (p : ℝ) ≠ 0)).mp
    (wrap_inj (h hp i) (h hp j) he')
  exact Fin.ext (Nat.cast_injective ht)

theorem step_surjective {p : ℕ} (hp : 0 < p) {q : ℤ} (hq : q = 1 ∨ q = -1)
    (x : Turn) (hx : wind p x = 0) : ∃ j : Fin p, step p q j.val = x := by
  have h (y : Turn) (hy : wind p y = 0) : ∃ j : Fin p, step p 1 j.val = y := by
    obtain ⟨m, hm, he⟩ := (AddCircle.nsmul_eq_zero_iff hp).mp hy
    rw [mul_one] at he
    exact ⟨⟨m, hm⟩, (step_pos _).trans he⟩
  rcases hq with rfl | rfl
  · exact h x hx
  obtain ⟨j, he⟩ := h (-x) (by rw [wind_neg, hx, neg_zero])
  exact ⟨j, by rw [step_neg, he, neg_neg]⟩

end TopologyByExample.CWOctagon
