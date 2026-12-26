/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.DerivativeRange
import TopologyByExample.Theorems.Banach.Asplund.Ekeland
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.FDeriv.Congr

/-!
# The derivative range of a bounded bump

A differentiable real-valued function which is positive at zero, bounded
above and vanishes outside a ball has a derivative range dense in a
neighbourhood of zero in the dual. Subtract a small linear functional
truncated to stay bounded, and apply Ekeland's variational principle.
At the resulting near-maximum the truncation has no effect.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A local one-sided linear bound on the increase of a differentiable function
bounds the norm of its derivative at the base point. -/
theorem norm_derivative_le_of_local_upper_bound {f : E → ℝ} {L : StrongDual ℝ E}
    {a : E} {c : ℝ} (hf : HasFDerivAt f L a) (hc : 0 ≤ c)
    (h : ∀ᶠ x in 𝓝 a, f x ≤ f a + c * dist a x) : ‖L‖ ≤ c := by
  refine le_of_forall_pos_le_add fun η hη ↦ ?_
  obtain ⟨δ, hδ, hD⟩ := hasFDerivAt_iff_error_bound.mp hf η hη
  obtain ⟨r, hr, hr'⟩ := eventually_nhds_iff_ball.mp h
  have hl (v : E) (hv : ‖v‖ < min δ r) : L v ≤ (c + η) * ‖v‖ := by
    have hdist : dist a (a + v) = ‖v‖ := by rw [dist_comm, dist_eq_norm, add_sub_cancel_left]
    have h' := hr' (a + v) (by rw [mem_ball, dist_comm, hdist]; exact (lt_min_iff.mp hv).2)
    rw [hdist] at h'
    have ht := hD v (lt_min_iff.mp hv).1
    rw [Real.norm_eq_abs, abs_le] at ht
    linarith
  refine ContinuousLinearMap.opNorm_le_of_ball (lt_min hδ hr) (by positivity) fun v hv ↦ ?_
  rw [mem_ball_zero_iff] at hv
  have hn := hl (-v) (by rwa [norm_neg])
  rw [map_neg, norm_neg] at hn
  rw [Real.norm_eq_abs, abs_le]
  exact ⟨neg_le.mp hn, hl v hv⟩

/-- In a Banach space, the closure of the derivative range of a bounded
differentiable bump contains an explicit open ball in the dual. -/
theorem ball_subset_closure_range_fderiv [CompleteSpace E] {f : E → ℝ}
    (hf : Differentiable ℝ f) (hb : BddAbove (range f)) (h0 : 0 < f 0)
    {R : ℝ} (hR : 0 < R) (hvan : ∀ x, R < ‖x‖ → f x = 0) :
    ball (0 : StrongDual ℝ E) (f 0 / 2 / R) ⊆ closure (range (fderiv ℝ f)) := by
  intro ψ hψ
  rw [mem_ball_zero_iff, lt_div_iff₀ hR] at hψ
  let c := f 0 / 2
  have hc : 0 < c := half_pos h0
  let g (x : E) := f x - min c (max (-c) (ψ x))
  have hg : Continuous g := hf.continuous.sub (continuous_const.min
    (continuous_const.max ψ.continuous))
  obtain ⟨M, hM⟩ := hb
  have hgB : BddAbove (range g) := by
    refine ⟨M + c, forall_mem_range.mpr fun x ↦ ?_⟩
    have hl : -c ≤ min c (max (-c) (ψ x)) := le_min (by linarith) (le_max_left _ _)
    have hu : f x ≤ M := hM (mem_range_self x)
    unfold g
    linarith
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨a, ha, hs⟩ := ekeland_max hg hgB 0 (half_pos hε)
  have hnorm : ‖a‖ ≤ R := by
    by_contra! hn
    have hu : g 0 = f 0 := by
      simp [g, max_eq_right (neg_nonpos.mpr hc.le), min_eq_right hc.le]
    have hl : -c ≤ min c (max (-c) (ψ a)) := le_min (by linarith) (le_max_left _ _)
    rw [hu] at ha
    unfold g at ha
    rw [hvan a hn] at ha
    linarith [show f 0 = 2 * c by unfold c; ring, mul_nonneg (half_pos hε).le
      (dist_nonneg (x := (0 : E)) (y := a))]
  have hlt : |ψ a| < c :=
    (ψ.le_opNorm_of_le hnorm).trans_lt hψ
  have he : g =ᶠ[𝓝 a] (f - ⇑ψ) := by
    filter_upwards [ψ.continuous.abs.continuousAt.eventually (gt_mem_nhds hlt)] with x hx
    have ht : |ψ x| < c := hx
    obtain ⟨h₁, h₂⟩ := abs_lt.mp ht
    simp [g, max_eq_right h₁.le, min_eq_right h₂.le]
  have hD : HasFDerivAt g (fderiv ℝ f a - ψ) a :=
    ((hf a).hasFDerivAt.sub ψ.hasFDerivAt).congr_of_eventuallyEq he
  have hu : ∀ᶠ x in 𝓝 a, g x ≤ g a + ε / 2 * dist a x :=
    Eventually.of_forall fun x ↦ (eq_or_ne x a).elim (fun he ↦ by simp [he])
      (fun hn ↦ (hs x hn).le)
  refine ⟨_, mem_range_self a, ?_⟩
  rw [dist_comm, dist_eq_norm]
  exact (norm_derivative_le_of_local_upper_bound hD (half_pos hε).le hu).trans_lt
    (half_lt_self hε)

end TopologyByExample.Banach
