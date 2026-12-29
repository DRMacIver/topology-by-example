/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Group.Abs
public import Mathlib.Algebra.Order.Group.Int
import Mathlib.Data.Int.Init

/-!
# Rigidity of the two-way infinite path

The successive differences of a unit-step walk on the integer line are `1` or `-1`. A change of
sign would immediately retrace an edge, so a walk without backtracking has constant slope.
This gives the same rigidity argument for contact graphs and for projections of their
automorphisms to an integer coordinate.

The statements generalise and replace private lemmas of Evgenii Pavlov's homeomorphism-profile
solutions (`int_line_iso`, `int_inj_step_lin` and `intEdge_aut`), written by Antigravity
(Google's Gemini 4 Neon) working under their direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.IntegerPath

/-- A function constant on each pair of successive integers is constant. -/
public theorem eq_apply_zero {α : Type*} {g : ℤ → α} (h : ∀ n, g (n + 1) = g n) (n : ℤ) :
    g n = g 0 := by
  induction n using Int.induction_on with
  | zero => rfl
  | succ i ih => exact (h i).trans ih
  | pred i ih => rw [← h, sub_add_cancel, ih]

/-- A walk on the integer line which never retraces an edge is a translation or a reflection. -/
public theorem eq_add_or_sub {f : ℤ → ℤ} (hstep : ∀ n, |f (n + 1) - f n| = 1)
    (hback : ∀ n, f (n + 1 + 1) ≠ f n) :
    (∀ n, f n = f 0 + n) ∨ (∀ n, f n = f 0 - n) := by
  have step (n : ℤ) := (abs_eq (by decide : (0 : ℤ) ≤ 1)).mp (hstep n)
  have slope : ∀ n, f (n + 1) - f n = f (0 + 1) - f 0 := by
    apply eq_apply_zero (g := fun n ↦ f (n + 1) - f n)
    intro n
    have := step n
    have := step (n + 1)
    have := hback n
    omega
  rcases step 0 with h | h
  · left
    have hc : ∀ n, f (n + 1) - (n + 1) = f n - n := by
      intro n
      have := slope n
      omega
    intro n
    have := eq_apply_zero (g := fun n ↦ f n - n) hc n
    omega
  · right
    have hc : ∀ n, f (n + 1) + (n + 1) = f n + n := by
      intro n
      have := slope n
      omega
    intro n
    have := eq_apply_zero (g := fun n ↦ f n + n) hc n
    omega

/-- An injective walk fixing zero is either the identity or negation. -/
public theorem eq_self_or_neg {f : ℤ → ℤ} (hf : Function.Injective f) (hzero : f 0 = 0)
    (hstep : ∀ n, |f (n + 1) - f n| = 1) :
    (∀ n, f n = n) ∨ (∀ n, f n = -n) := by
  simpa only [hzero, zero_add, zero_sub] using eq_add_or_sub hstep (fun n ↦ hf.ne (by omega))

end TopologyByExample.OpenProblems.Solutions.IntegerPath
