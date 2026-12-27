/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Basic
import TopologyByExample.Theorems.FiniteNets
import MLC.FirstStep

/-!
# Uniform growth of derivatives from inverse branches

Suppose that a family of entire maps preserves a compact set and
tends to infinity on a dense set near it. If every point has inverse
branches on discs of fixed radius around the images, the derivatives
grow uniformly on the compact set. The only input from univalent
function theory is the quarter theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology Metric Bornology

namespace TopologyByExample

variable {r A : ℝ} {z w : ℂ}

/-- If the image of a nearby point leaves the domain of an inverse
branch, Koebe's theorem gives a lower bound for the derivative of the
original map. -/
theorem lt_norm_deriv_of_inverse_branch {f g : ℂ → ℂ} (hf : Differentiable ℂ f)
    (hr : 0 < r) (hg : DifferentiableOn ℂ g (ball (f z) r))
    (hfg : LeftInvOn f g (ball (f z) r)) (hz : g (f z) = z) (ha : 0 < A)
    (hw : dist w z < r / (4 * A)) (he : f w ∉ ball (f z) r) :
    A < ‖deriv f z‖ := by
  have hd := hg.differentiableAt (ball_mem_nhds (f z) hr)
  have hh : f ∘ g =ᶠ[𝓝 (f z)] id :=
    Filter.eventually_of_mem (ball_mem_nhds _ hr) fun _ h ↦ hfg h
  have hm := congrArg norm hh.deriv_eq
  rw [deriv_comp _ (hf _) hd, hz, norm_mul, deriv_id, norm_one] at hm
  by_contra! h
  have h₁ : 1 ≤ A * ‖deriv g (f z)‖ :=
    hm.ge.trans (mul_le_mul_of_nonneg_right h (norm_nonneg _))
  have h₂ : r / (4 * A) ≤ r * ‖deriv g (f z)‖ / 4 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_left h₁ hr.le]
  have hi : InjOn g (ball (f z) r) := hfg.injOn
  have hq := MLC.koebe.quarter hr hg hi
  rw [hz] at hq
  obtain ⟨u, hu, rfl⟩ := hq (mem_ball.mpr (hw.trans_le h₂))
  exact he ((hfg hu).symm ▸ hu)

/-- Uniform derivative growth on an invariant compactum. The escaping
points need only accumulate on the set, and the index can be an arbitrary
filter. -/
theorem eventually_lt_norm_deriv_of_escape {ι : Type*} {l : Filter ι}
    {K D : Set ℂ} (hk : IsCompact K) (hd : K ⊆ closure D)
    {F : ι → ℂ → ℂ} (hf : ∀ i, Differentiable ℂ (F i))
    (hm : ∀ i, MapsTo (F i) K K) (he : ∀ w ∈ D, Tendsto (fun i ↦ F i w) l (cobounded ℂ))
    (hr : 0 < r) (hb : ∀ i, ∀ z ∈ K, ∃ g, DifferentiableOn ℂ g (ball (F i z) r) ∧
      LeftInvOn (F i) g (ball (F i z) r) ∧ g (F i z) = z) (ha : 0 < A) :
    ∀ᶠ i in l, ∀ z ∈ K, A < ‖deriv (F i) z‖ := by
  obtain ⟨R, hR⟩ := hk.isBounded.subset_closedBall 0
  have h : ∀ w ∈ D, ∀ᶠ i in l, F i w ∉ closedBall 0 (R + r) :=
    fun w hw ↦ (he w hw).eventually (isBounded_def.mp isBounded_closedBall)
  filter_upwards [eventually_forall_exists_near hk hd (by positivity : 0 < r / (4 * A)) h]
    with i hi z hz
  obtain ⟨g, hg, hfg, heq⟩ := hb i z hz
  obtain ⟨w, _, hw, hw'⟩ := hi z hz
  refine lt_norm_deriv_of_inverse_branch (hf i) hr hg hfg heq ha
    ((dist_comm w z).trans_lt hw) fun hw₀ ↦ hw' (mem_closedBall.mpr ?_)
  have h₁ := mem_closedBall.mp (hR (hm i hz))
  have h₂ := mem_ball.mp hw₀
  linarith only [dist_triangle (F i w) (F i z) 0, h₁, h₂]

end TopologyByExample
