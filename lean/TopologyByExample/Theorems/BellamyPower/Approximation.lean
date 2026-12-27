/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Charts
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith

/-!
# Approximation of a circle map through an interval

A fine enough interval chart makes the given map oscillate very little
over neighbouring fibres. Choose a continuous path of approximate values
by convex selection in the complex plane, then normalize.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open unitInterval Metric MeanChainable

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private theorem plane_approximation (h : IntervalCharts X) {f : X → Circle} (hf : Continuous f) :
    ∃ (p : X → I) (g : C(I, ℂ)), Continuous p ∧ Surjective p ∧
      ∀ x, dist (g (p x)) (f x).val < 1 / 4 := by
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous (continuous_subtypeVal.comp hf))
    (1 / 8) (by norm_num)
  obtain ⟨p, hp, ho, he⟩ := h η hη
  obtain ⟨δ, hδ, ht⟩ := chart_tolerance (continuous_subtypeVal.comp hp)
    (fun x y hxy ↦ he x y (Subtype.ext hxy))
  have hs (x y : X) (hxy : dist (p x) (p y) < δ) :
      dist (f x).val (f y).val < 1 / 8 := by
    apply hu
    apply ht
    rwa [← Real.dist_eq]
  have hsurj := ho
  choose s hs' using ho
  let B (t : I) := ball (f (s t)).val (1 / 8)
  have hc (t : I) : ∃ z : ℂ, ∀ᶠ u in 𝓝 t, z ∈ B u := by
    refine ⟨(f (s t)).val, Filter.mem_of_superset (ball_mem_nhds t hδ) fun u hu' ↦ ?_⟩
    apply mem_ball.mpr
    apply hs
    rw [hs', hs', dist_comm]
    exact mem_ball.mp hu'
  obtain ⟨g, hg⟩ := exists_continuous_forall_mem_convex_of_local_const
    (t := B) (fun t ↦ convex_ball _ _) hc
  refine ⟨p, g, hp, hsurj, fun x ↦ ?_⟩
  have h₁ := mem_ball.mp (hg (p x))
  have h₂ := hs (s (p x)) x (by rw [hs', dist_self]; exact hδ)
  exact (dist_triangle _ _ _).trans_lt (show
    dist (g (p x)) (f (s (p x))).val + dist (f (s (p x))).val (f x).val < 1 / 4 by linarith)

private theorem normalization {g : C(I, ℂ)} (h : ∀ t, g t ≠ 0) :
    ∃ γ : C(I, Circle), ∀ t, dist (γ t).val (g t) = |1 - ‖g t‖| := by
  let a (t : I) := Circle.exp (g t).arg
  have he (t) : (‖g t‖ : ℂ) * (a t).val = g t := Complex.norm_mul_exp_arg_mul_I _
  have ha : Continuous a := by
    have hp (t : I) : (‖g t‖ : ℂ) ≠ 0 := by simp [h t]
    have eq : (fun t ↦ (a t).val) = fun t ↦ g t / (‖g t‖ : ℂ) := by
      funext t
      exact (eq_div_iff (hp t)).mpr ((mul_comm _ _).trans (he t))
    apply continuous_induced_rng.mpr
    change Continuous (fun t ↦ (a t).val)
    rw [eq]
    exact g.continuous.div (Complex.continuous_ofReal.comp g.continuous.norm) hp
  refine ⟨⟨a, ha⟩, fun t ↦ ?_⟩
  change dist (a t).val (g t) = _
  rw [dist_eq_norm, show (a t).val - g t = ((1 - ‖g t‖ : ℝ) : ℂ) * (a t).val by
    rw [Complex.ofReal_sub, Complex.ofReal_one, sub_mul, one_mul, he]]
  rw [norm_mul, Circle.norm_coe, mul_one, Complex.norm_real, Real.norm_eq_abs]

theorem circle_approximation (h : IntervalCharts X) {f : X → Circle} (hf : Continuous f) :
    ∃ (p : X → I) (γ : C(I, Circle)), Continuous p ∧
      ∀ x, dist (f x).val (γ (p x)).val < 1 := by
  obtain ⟨p, g, hp, ho, hc⟩ := plane_approximation h hf
  have hu (x) : |1 - ‖g (p x)‖| < 1 / 4 := by
    have ht := abs_norm_sub_norm_le (f x).val (g (p x))
    rw [Circle.norm_coe, ← dist_eq_norm, dist_comm] at ht
    exact ht.trans_lt (hc x)
  have hn (t) : g t ≠ 0 := by
    obtain ⟨x, rfl⟩ := ho t
    intro he
    have ht := hu x
    norm_num [he] at ht
  obtain ⟨γ, he⟩ := normalization hn
  refine ⟨p, γ, hp, fun x ↦ ?_⟩
  rw [dist_comm]
  apply (dist_triangle _ (g (p x)) _).trans_lt
  rw [he]
  linarith [hu x, hc x]

end TopologyByExample.BellamyPower
