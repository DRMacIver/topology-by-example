/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.RationalSeries

/-!
# Detecting convergence by finite rational approximations

Common finite approximations give uniform convergence of all coefficients.
They also give convergence of values at signs which stabilize one variable
at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology

variable {α κ : Type*} {D : Filter α} {g : α → Series κ} {f : Series κ} {d : ℕ} {C : ℝ}

/-- Each tolerance admits a common finite approximation to the limit and
eventually to every term. -/
def RationalLimit [DecidableEq κ] (D : Filter α) (g : α → Series κ) (f : Series κ) :=
  ∀ ε > (0 : ℝ), ∃ p : RationalCode κ, Trims f (coefficients p) ε ∧
    ∀ᶠ x in D, Trims (g x) (coefficients p) ε

variable [DecidableEq κ]

/-- A finite rational series depends on finitely many signs. -/
theorem coefficients_eventually (p : RationalCode κ) {s : α → κ → Bool} {z : κ → Bool}
    (hs : ∀ i, ∀ᶠ x in D, s x i = z i) :
    ∀ᶠ x in D, value (coefficients p) (s x) = value (coefficients p) z := by
  have hh : ∀ᶠ x in D, ∀ a ∈ p, char a.1 (s x) = char a.1 z := by
    refine p.finite_toSet.eventually_all.mpr fun a _ ↦ ?_
    filter_upwards [a.1.finite_toSet.eventually_all.mpr fun i _ ↦ hs i] with x hx
    exact Finset.prod_congr rfl fun i hi ↦ congrArg sign (hx i hi)
  filter_upwards [hh] with x hx
  refine tsum_congr fun m ↦ ?_
  unfold coefficients
  rw [Finset.sum_mul, Finset.sum_mul]
  refine Finset.sum_congr rfl fun a ha ↦ ?_
  by_cases hm : a.1 = m
  · rw [← hm, hx a ha]
  simp [hm]

namespace RationalLimit

variable (h : RationalLimit D g f)

include h

/-- Uniform control of the coefficients, including positions depending on x. -/
theorem uniform {ε : ℝ} (he : 0 < ε) : ∀ᶠ x in D, ∀ m, |g x m - f m| < ε := by
  obtain ⟨p, hp, hh⟩ := h (ε / 3) (by positivity)
  filter_upwards [hh] with x hx
  intro m
  have h₁ : |g x m - coefficients p m| ≤ ε / 3 := by simpa using hx.error {m}
  have h₂ : |f m - coefficients p m| ≤ ε / 3 := by simpa using hp.error {m}
  rw [abs_sub_comm] at h₂
  exact (abs_sub_le _ (coefficients p m) _).trans_lt
    ((add_le_add h₁ h₂).trans_lt (by linarith))

/-- Convergence at a varying sign assignment. -/
theorem evaluates (hf : Weight f d C) (hw : ∀ᶠ x in D, Weight (g x) d C)
    {s : α → κ → Bool} {z : κ → Bool} (hs : ∀ i, ∀ᶠ x in D, s x i = z i) :
    Tendsto (fun x ↦ value (g x) (s x)) D (𝓝 (value f z)) := by
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  obtain ⟨p, hp, hh⟩ := h (ε / 3) (by positivity)
  filter_upwards [hw, hh, coefficients_eventually p hs] with x hw hx hv
  have h₁ := hx.eval hw (s x)
  rw [hv] at h₁
  have h₂ := hp.eval hf z
  rw [abs_sub_comm] at h₂
  rw [Real.dist_eq]
  exact (abs_sub_le _ (value (coefficients p) z) _).trans_lt
    ((add_le_add h₁ h₂).trans_lt (by linarith))

end RationalLimit

end TopologyByExample.Forcing.CaptureSmall.Walsh
