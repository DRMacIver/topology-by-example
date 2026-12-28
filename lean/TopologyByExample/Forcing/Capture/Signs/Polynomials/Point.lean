/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Probe
import Mathlib.Tactic.Linarith

/-!
# Probes at individual signs

Signed evaluations at distinct points satisfy the probe bounds with
degree, weight and budget all one. Meeting the two probes means splitting
the sequence of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter
variable {κ : Type*} [DecidableEq κ] {x : ℕ → κ}

/-- One signed variable. -/
def point (i : κ) (b : Bool) (m : Finset κ) : ℝ :=
  if m = {i} then sign b else 0

theorem weight_point (i : κ) (b : Bool) : Weight (point i b) 1 1 := by
  refine ⟨fun m hm ↦ ?_, fun s ↦ ?_⟩
  · exact ite_eq_right (fun h ↦ by simp [h] at hm)
  simp only [point, apply_ite abs, abs_sign, abs_zero, Finset.sum_ite_eq']
  split <;> simp

theorem value_point (i : κ) (b : Bool) (z : κ → Bool) :
    value (point i b) z = sign b * sign (z i) := by
  rw [value, tsum_eq_single {i}]
  · simp [point]
  · exact fun m hm ↦ by simp [point, hm]

/-- Check for a given sign on a sequence of distinct variables. -/
def Probe.points (hx : Function.Injective x) (b : Bool) : Probe κ where
  tests n := point (x n) b
  degree := 1
  cost := 1
  budget := 1
  limited n := weight_point _ _
  column m s := by
    by_cases h : ∃ n, m = {x n}
    · obtain ⟨n, rfl⟩ := h
      simp only [point, Finset.singleton_inj, hx.eq_iff, apply_ite abs, abs_sign, abs_zero,
        Finset.sum_ite_eq]
      split <;> simp
    push Not at h
    simp [point, h]

theorem Probe.points_frequent {hx : Function.Injective x} {b : Bool} {z : κ → Bool}
    (h : (points hx b).Met z) : ∃ᶠ n in atTop, z (x n) = b := by
  refine (h 1 zero_lt_one).mono fun n hn ↦ ?_
  change -1 < value (point (x n) b) z at hn
  rw [value_point] at hn
  cases he : z (x n) <;> cases b <;> simp [he, sign] at hn ⊢

end Walsh

end TopologyByExample.Forcing.CaptureSmall
