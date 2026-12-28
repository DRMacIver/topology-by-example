/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupInterpolation
public import TopologyByExample.Spaces.BernsteinGroupSeries
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Analytic weights fixing marked fibres

Squaring a bounded analytic function that vanishes precisely on a
finite set also fixes its first derivative there. This gives a common
factor for later changes to the horizontal map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open BernsteinGroup

variable {P : Set ℝ} {f g : ℝ → ℝ} {c d : ℝ}

/-- A function and its derivative vanish at all marked inputs. -/
def Flat (P : Set ℝ) (f : ℝ → ℝ) : Prop :=
  ∀ p ∈ P, f p = 0 ∧ deriv f p = 0

theorem smooth (h : Bound c f) : ContDiff ℝ ω f := h.analytic.contDiff

theorem diff (h : Bound c f) (x : ℝ) : DifferentiableAt ℝ f x :=
  (h.analytic x (mem_univ _)).differentiableAt

theorem bound_derivative (h : Bound c f) (x : ℝ) : |deriv f x| ≤ c := by
  rw [← Real.norm_eq_abs]
  apply norm_deriv_le_of_lip' h.nonneg
  exact Eventually.of_forall fun y ↦ by
    rw [Real.norm_eq_abs, Real.norm_eq_abs]
    exact h.lip y x

theorem power_bound (h : Bound c f) (n : ℕ) : ∃ a, Bound a (fun x ↦ f x ^ n) := by
  induction n with
  | zero => exact ⟨1, by simpa using Bound.one⟩
  | succ n ih =>
    obtain ⟨a, ha⟩ := ih
    exact ⟨_, by simpa only [pow_succ] using ha.mul h⟩

theorem Flat.mul (h : Flat P f) (hf : Bound c f) (hg : Bound d g) :
    Flat P (fun x ↦ f x * g x) := by
  intro p hp
  obtain ⟨ha, hb⟩ := h p hp
  simp [deriv_fun_mul (diff hf p) (diff hg p), ha, hb]

/-- A real analytic weight vanishing to order at least two at the
prescribed finite set and nonzero everywhere else. -/
theorem weight (hp : P.Finite) :
    ∃ (w : ℝ → ℝ) (c : ℝ), Bound c w ∧ Flat P w ∧ ∀ x, w x = 0 ↔ x ∈ P := by
  obtain ⟨c, q, hq, hz⟩ := packet hp
  refine ⟨_, _, hq.mul hq, ?_, fun x ↦ by simp [hz]⟩
  intro p h
  simp [deriv_fun_mul (diff hq p) (diff hq p), (hz p).mpr h]

theorem shifted_kernel (N : ℝ) :
    InjOn (fun x ↦ kernel (x - (N + 1))) (Iic N) := by
  intro x hx y hy h
  change x ≤ N at hx
  change y ≤ N at hy
  simp only [kernel, sub_right_inj, inv_inj, add_right_inj] at h
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with h | h <;> linarith

end TopologyByExample.JonesAdditive
