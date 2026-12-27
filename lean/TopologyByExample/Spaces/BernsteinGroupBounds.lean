/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Inv
public import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Small holomorphic perturbations of the real line

A single number controls the size in a strip about the real line
and the Lipschitz constant on the line. This keeps both analyticity
and invertibility at the limit of an interpolation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

/-- An open strip containing the real line. -/
def strip : Set ℂ := {z | |z.im| < 1 / 2}

theorem strip_open : IsOpen strip :=
  isOpen_lt Complex.continuous_im.abs continuous_const

theorem mem_strip (x : ℝ) : (x : ℂ) ∈ strip := by
  change |(x : ℂ).im| < _
  simp

/-- Real Lipschitz bound and a bounded holomorphic extension. -/
structure Bound (c : ℝ) (f : ℝ → ℝ) : Prop where
  /-- Bound on the real Lipschitz constant. -/
  lip : ∀ x y, |f x - f y| ≤ c * |x - y|
  /-- A holomorphic extension of comparable size. -/
  extends_to : ∃ F : ℂ → ℂ, DifferentiableOn ℂ F strip ∧
    (∀ x : ℝ, F x = f x) ∧ ∀ z ∈ strip, ‖F z‖ ≤ c

namespace Bound

variable {c d : ℝ} {f g : ℝ → ℝ}

theorem abs_le (h : Bound c f) (x : ℝ) : |f x| ≤ c := by
  obtain ⟨F, -, hf, hb⟩ := h.extends_to
  simpa only [hf, Complex.norm_real, Real.norm_eq_abs] using hb _ (mem_strip x)

theorem nonneg (h : Bound c f) : 0 ≤ c := (abs_nonneg _).trans (h.abs_le 0)

theorem mono (h : Bound c f) (hc : c ≤ d) : Bound d f where
  lip x y := (h.lip x y).trans (mul_le_mul_of_nonneg_right hc (abs_nonneg _))
  extends_to := by
    obtain ⟨F, hf, he, hb⟩ := h.extends_to
    exact ⟨F, hf, he, fun z hz ↦ (hb z hz).trans hc⟩

theorem scale (h : Bound c f) (a : ℝ) : Bound (|a| * c) (fun x ↦ a * f x) where
  lip x y := by
    rw [← mul_sub, abs_mul, mul_assoc]
    exact mul_le_mul_of_nonneg_left (h.lip x y) (abs_nonneg _)
  extends_to := by
    obtain ⟨F, hf, he, hb⟩ := h.extends_to
    refine ⟨fun z ↦ a * F z, (differentiableOn_const _).mul hf, ?_, ?_⟩
    · intro x
      simp only [he, Complex.ofReal_mul]
    · intro z hz
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
      exact mul_le_mul_of_nonneg_left (hb z hz) (abs_nonneg _)

theorem mul (h : Bound c f) (k : Bound d g) : Bound (2 * c * d) (fun x ↦ f x * g x) where
  lip x y := by
    have hc := h.nonneg
    have hd := k.nonneg
    calc
      _ = |f x * (g x - g y) + (f x - f y) * g y| := by congr 1; ring
      _ ≤ |f x| * |g x - g y| + |f x - f y| * |g y| := by
        rw [← abs_mul, ← abs_mul]
        exact abs_add_le _ _
      _ ≤ c * (d * |x - y|) + c * |x - y| * d :=
        add_le_add (mul_le_mul (h.abs_le x) (k.lip x y) (abs_nonneg _) hc)
          (mul_le_mul (h.lip x y) (k.abs_le y) (abs_nonneg _) (by positivity))
      _ = _ := by ring
  extends_to := by
    obtain ⟨F, hf, he, hb⟩ := h.extends_to
    obtain ⟨G, hg, hi, hu⟩ := k.extends_to
    refine ⟨fun z ↦ F z * G z, hf.mul hg, ?_, ?_⟩
    · intro x
      simp only [he, hi, Complex.ofReal_mul]
    · intro z hz
      rw [norm_mul]
      exact mul_le_mul ((hb z hz).trans (by linarith [h.nonneg])) (hu z hz)
        (norm_nonneg _) (mul_nonneg (by norm_num) h.nonneg)

theorem one : Bound 1 (fun _ ↦ 1) where
  lip x y := by simp
  extends_to := ⟨fun _ ↦ 1, differentiableOn_const _, by simp, by simp⟩

theorem zero : Bound 0 (fun _ ↦ 0) where
  lip x y := by simp
  extends_to := ⟨fun _ ↦ 0, differentiableOn_const _, by simp, by simp⟩

end Bound

end TopologyByExample.BernsteinGroup
