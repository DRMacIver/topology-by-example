/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaBand
import Mathlib.Analysis.Real.Sqrt

/-!
# Continuous real branches of the inverse iterates

The interval between the outer fixed point and its negative
has all inverse images real when the parameter is at most minus
two. Any continuous moving target in this interval can be lifted
through a prescribed inverse orbit at any one parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {f : ℝ → ℝ} {d x : ℝ}

/-- A real square root branch chosen by the sign at a prescribed
point. The branch is continuous on the line and the inverse
equation holds on the ray of parameters at most minus two. -/
theorem exists_continuous_real_preimage (hf : Continuous f)
    (hb : ∀ c ≤ -2, |f c| ≤ realJuliaRadius c) (hx : x ^ 2 + d = f d) :
    ∃ g : ℝ → ℝ, Continuous g ∧ g d = x ∧ ∀ c ≤ -2,
      g c ^ 2 + c = f c ∧ |g c| ≤ realJuliaRadius c := by
  let r (c : ℝ) := Real.sqrt (f c - c)
  have hr : Continuous r := (hf.sub continuous_id).sqrt
  have he : r d = |x| := by
    unfold r
    rw [← hx, add_sub_cancel_right, Real.sqrt_sq_eq_abs]
  have h (c : ℝ) (hc : c ≤ -2) : r c ^ 2 + c = f c ∧ |r c| ≤ realJuliaRadius c := by
    have hn : c ≤ f c := (le_neg_realJuliaRadius hc).trans (abs_le.mp (hb c hc)).1
    have hq : r c ^ 2 = f c - c := Real.sq_sqrt (sub_nonneg.mpr hn)
    refine ⟨by rw [hq, sub_add_cancel], ?_⟩
    apply (sq_le_sq₀ (abs_nonneg _) (realJuliaRadius_pos _).le).mp
    rw [sq_abs, hq]
    linarith [realJuliaRadius_fixed (show c ≤ 1 / 4 by linarith), (abs_le.mp (hb c hc)).2]
  rcases le_total 0 x with hp | hn
  · exact ⟨r, hr, he.trans (abs_of_nonneg hp), h⟩
  · exact ⟨fun c ↦ -r c, hr.neg, by change -r d = x; rw [he, abs_of_nonpos hn, neg_neg],
      fun c hc ↦ by simpa only [neg_sq, abs_neg] using h c hc⟩

/-- Prescribe a finite real precritical orbit and continue it to
all parameters of the ray, preserving the hitting time. -/
theorem exists_continuous_real_precritical {n : ℕ}
    (hx : (fun t : ℝ ↦ t ^ 2 + d)^[n] x = 0) :
    ∃ g : ℝ → ℝ, Continuous g ∧ g d = x ∧ ∀ c ≤ -2,
      (fun t : ℝ ↦ t ^ 2 + c)^[n] (g c) = 0 ∧ |g c| ≤ realJuliaRadius c := by
  induction n generalizing x with
  | zero =>
    change x = 0 at hx
    subst x
    exact ⟨fun _ ↦ 0, continuous_const, rfl, fun c _ ↦
      ⟨rfl, by rw [abs_zero]; exact (realJuliaRadius_pos c).le⟩⟩
  | succ n ih =>
    rw [iterate_succ_apply] at hx
    obtain ⟨f, hf, he, h⟩ := ih hx
    obtain ⟨g, hg, hg', h'⟩ :=
      exists_continuous_real_preimage hf (fun c hc ↦ (h c hc).2) he.symm
    refine ⟨g, hg, hg', fun c hc ↦ ⟨?_, (h' c hc).2⟩⟩
    rw [iterate_succ_apply, (h' c hc).1]
    exact (h c hc).1

end TopologyByExample
