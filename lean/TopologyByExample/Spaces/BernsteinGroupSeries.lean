/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupBounds
public import Mathlib.Analysis.Complex.LocallyUniformLimit
public import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# Summing bounded analytic increments

The holomorphic extensions converge uniformly on a common strip.
Their sum on the real line is again real analytic.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

namespace Bound

theorem add {c d : ℝ} {f g : ℝ → ℝ} (h : Bound c f) (k : Bound d g) :
    Bound (c + d) (fun x ↦ f x + g x) where
  lip x y := by
    rw [add_sub_add_comm, add_mul]
    exact (abs_add_le _ _).trans (add_le_add (h.lip x y) (k.lip x y))
  extends_to := by
    obtain ⟨F, hf, he, hb⟩ := h.extends_to
    obtain ⟨G, hg, hi, hu⟩ := k.extends_to
    refine ⟨fun z ↦ F z + G z, hf.add hg, ?_, ?_⟩
    · intro x
      simp only [he, hi, Complex.ofReal_add]
    · intro z hz
      exact (norm_add_le _ _).trans (add_le_add (hb z hz) (hu z hz))

theorem summable {c : ℕ → ℝ} {f : ℕ → ℝ → ℝ} (h : ∀ n, Bound (c n) (f n))
    (hc : Summable c) (x : ℝ) : Summable fun n ↦ f n x :=
  Summable.of_norm_bounded hc (fun n ↦ by simpa only [Real.norm_eq_abs] using (h n).abs_le x)

theorem tsum {c : ℕ → ℝ} {f : ℕ → ℝ → ℝ} {a : ℝ} (h : ∀ n, Bound (c n) (f n))
    (hc : HasSum c a) : Bound a (fun x ↦ ∑' n, f n x) where
  lip x y := by
    have hx := summable h hc.summable x
    have hy := summable h hc.summable y
    have hu (n : ℕ) : ‖f n x - f n y‖ ≤ c n * |x - y| := by
      rw [Real.norm_eq_abs]
      exact (h n).lip x y
    simpa only [hx.tsum_sub hy, Real.norm_eq_abs] using
      tsum_of_norm_bounded (hc.mul_right |x - y|) hu
  extends_to := by
    choose F hd he hb using fun n ↦ (h n).extends_to
    refine ⟨fun z ↦ ∑' n, F n z,
      Complex.differentiableOn_tsum_of_summable_norm hc.summable hd strip_open hb, ?_, ?_⟩
    · intro x
      simp only [he, Complex.ofReal_tsum]
    · intro z hz
      exact tsum_of_norm_bounded hc (fun n ↦ hb n z hz)

theorem analytic {c : ℝ} {f : ℝ → ℝ} (h : Bound c f) : AnalyticOnNhd ℝ f univ := by
  obtain ⟨F, hf, he, -⟩ := h.extends_to
  intro x _
  have ha : AnalyticAt ℂ F x := (hf.analyticOnNhd strip_open) x (mem_strip x)
  simpa only [he, Complex.ofReal_re] using ha.re_ofReal

end Bound

end TopologyByExample.BernsteinGroup
