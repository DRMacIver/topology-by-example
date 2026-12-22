/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTelescope.Base

/-!
# Pushing the telescope to a higher level

Push the lower cylinders to height `n + t`, leaving higher points fixed.
The formula at a seam is independent of the chosen cylinder. Each complete
step applies the degree-two map once to the sphere at the lower end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.DyadicTelescope

/-- Formula on the disjoint cylinders before descent. -/
def move (n : ℕ) (t : I) (a : Params) : Space :=
  if a.1 < n then pt n t (step^[n - a.1] a.2.2)
  else if a.1 = n then pt n (max t a.2.1) a.2.2
  else proj a

private theorem crossing (n : ℕ) (t : I) (m : ℕ) (x : S) :
    move n t (m, 1, x) = move n t (m + 1, 0, step x) := by
  rcases lt_trichotomy m n with h | rfl | h
  · have he : n - m = (n - (m + 1)) + 1 := by omega
    rcases (Nat.succ_le_iff.mpr h).eq_or_lt with rfl | h'
    · simp [move]
    · simp [move, h, h', he, iterate_succ_apply]
  · simpa [move, max_eq_right (show t ≤ (1 : I) from t.property.2), show ¬ m + 1 < m by omega,
      show m + 1 ≠ m by omega, pt] using seam m x
  · simpa [move, not_lt.mpr h.le, h.ne', show ¬ m + 1 < n by omega,
      show m + 1 ≠ n by omega, pt] using seam m x

/-- Push all points below height `n + t` up to that height. -/
def push (n : ℕ) (t : I) (x : Space) : Space :=
  move n t (surjInv surjective_proj x)

private theorem push_proj (n : ℕ) (t : I) (a : Params) :
    push n t (proj a) = move n t a :=
  compatible (move n t) (crossing n t) (surjInv_eq surjective_proj (proj a))

theorem push_pt (n : ℕ) (t : I) (m : ℕ) (s : I) (x : S) :
    push n t (pt m s x) = if m < n then pt n t (step^[n - m] x)
      else if m = n then pt n (max t s) x else pt m s x :=
  push_proj n t (m, s, x)

theorem continuous_push (n : ℕ) : Continuous (fun z : I × Space ↦ push n z.1 z.2) := by
  apply quotient.continuous_lift_prod_right
  simp only [push_proj]
  suffices h : Continuous (fun z : ℕ × I × I × S ↦ move n z.2.1 (z.1, z.2.2)) from
    h.comp (show Continuous (fun z : I × Params ↦ (z.2.1, z.1, z.2.2)) by fun_prop)
  apply continuous_prod_of_discrete_left.mpr
  intro m
  by_cases h : m < n
  · simp only [move, h, ite_true]
    exact (continuous_pt n).comp
      (continuous_fst.prodMk ((step.continuous.iterate _).comp continuous_snd.snd))
  by_cases he : m = n
  · simp only [move, he, lt_self_iff_false, ite_false, ite_true]
    exact (continuous_pt n).comp
      ((continuous_fst.max continuous_snd.fst).prodMk continuous_snd.snd)
  · simp only [move, h, he, ite_false]
    exact (continuous_pt m).comp continuous_snd

theorem start (x : Space) : push 0 0 x = x := by
  obtain ⟨⟨m, s, x⟩, rfl⟩ := surjective_proj x
  change push 0 0 (pt m s x) = pt m s x
  rw [push_pt]
  simp only [Nat.not_lt_zero, ite_false]
  split <;> simp_all

theorem finish (n : ℕ) (x : Space) : push n 1 x = push (n + 1) 0 x := by
  obtain ⟨⟨m, s, x⟩, rfl⟩ := surjective_proj x
  change push n 1 (pt m s x) = push (n + 1) 0 (pt m s x)
  rw [push_pt, push_pt]
  rcases lt_trichotomy m n with h | rfl | h
  · rw [ite_eq_left h, ite_eq_left (by omega), seam, show n + 1 - m = n - m + 1 by omega,
      iterate_succ_apply']
  · simp [max_eq_left (show (1 : I) ≥ s from s.property.2), seam]
  · rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), max_eq_right
      (show (0 : I) ≤ s from s.property.1)]
    split <;> simp_all

/-- The sphere at an integral height. -/
def level (n : ℕ) : C(S, Space) :=
  ⟨pt n 0, (continuous_pt n).comp (continuous_const.prodMk continuous_id)⟩

@[simp] theorem height_level (n : ℕ) (x : S) : height (level n x) = n := by
  simp [level]

theorem push_level {m n : ℕ} (h : m ≤ n) (x : S) :
    push n 0 (level m x) = level n (step^[n - m] x) := by
  rcases h.eq_or_lt with rfl | h <;> simp [level, push_pt, *]

end TopologyByExample.DyadicTelescope
