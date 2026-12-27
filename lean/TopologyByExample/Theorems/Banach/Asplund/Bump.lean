/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Basic
public import TopologyByExample.Theorems.Banach.Asplund.EkelandDerivative
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.FDeriv.Pow
import Mathlib.Analysis.LocallyConvex.Basic

/-!
# Differentiable bumps and the Asplund property

A Banach space with a Fréchet-differentiable bump is Asplund. Restricting
the bump reduces the proof to the separable case. A quadratic change of
values makes the bump bounded above and positive at zero. The closure
of its derivative range contains a ball in the dual, and the derivative
range is separable. Thus the dual is separable as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.Banach

/-- A Fréchet-differentiable real-valued function nonzero at the origin
and zero outside a bounded set exists. -/
def HasDifferentiableBump (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∃ f : E → ℝ, Differentiable ℝ f ∧ f 0 ≠ 0 ∧ ∃ R : ℝ, ∀ x, R < ‖x‖ → f x = 0

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Differentiable bumps restrict to linear isometric subspaces. -/
theorem HasDifferentiableBump.of_isometry (h : HasDifferentiableBump E) (i : F →ₗᵢ[ℝ] E) :
    HasDifferentiableBump F := by
  obtain ⟨f, hf, h0, R, hR⟩ := h
  exact ⟨f ∘ i, hf.comp i.toContinuousLinearMap.differentiable, by simpa using h0,
    R, fun x hx ↦ hR _ (by rwa [i.norm_map])⟩

/-- A quadratic change of values gives a bump attaining a positive maximum at zero. -/
theorem HasDifferentiableBump.exists_max_at_zero (h : HasDifferentiableBump E) :
    ∃ f : E → ℝ, Differentiable ℝ f ∧ 0 < f 0 ∧ (∀ x, f x ≤ f 0) ∧
      ∃ R : ℝ, 0 < R ∧ ∀ x, R < ‖x‖ → f x = 0 := by
  obtain ⟨b, hb, h0, R, hR⟩ := h
  let f (x : E) := b 0 ^ 2 - (b x - b 0) ^ 2
  have hf : f 0 = b 0 ^ 2 := by simp [f]
  refine ⟨f, by unfold f; fun_prop, hf.symm ▸ sq_pos_of_ne_zero h0, fun x ↦ ?_,
    max R 1, zero_lt_one.trans_le (le_max_right _ _), fun x hx ↦ ?_⟩
  · rw [hf]
    exact sub_le_self _ (sq_nonneg _)
  · simp [f, hR x ((le_max_left _ _).trans_lt hx)]

/-- The derivatives of a differentiable bump bounded above and positive at
the origin span a dense subspace of the dual. -/
theorem dense_span_range_fderiv [CompleteSpace E] {f : E → ℝ}
    (hf : Differentiable ℝ f) (hb : BddAbove (range f)) (h0 : 0 < f 0)
    {R : ℝ} (hR : 0 < R) (hvan : ∀ x, R < ‖x‖ → f x = 0) :
    Dense (Submodule.span ℝ (range (fderiv ℝ f)) : Set (StrongDual ℝ E)) := by
  apply Submodule.dense_iff_topologicalClosure_eq_top.mpr
  apply Absorbent.submodule_eq_top
  apply absorbent_nhds_zero
  exact Filter.mem_of_superset (ball_mem_nhds _ (div_pos (half_pos h0) hR))
    ((ball_subset_closure_range_fderiv hf hb h0 hR hvan).trans
      (Submodule.closure_subset_topologicalClosure_span _))

/-- A separable Banach space admitting a differentiable bump has separable dual. -/
theorem HasDifferentiableBump.separableSpace_dual (h : HasDifferentiableBump E)
    [CompleteSpace E] [SeparableSpace E] : SeparableSpace (StrongDual ℝ E) := by
  obtain ⟨f, hf, h0, hm, R, hR, hv⟩ := h.exists_max_at_zero
  have hd := dense_span_range_fderiv hf ⟨f 0, forall_mem_range.mpr hm⟩ h0 hR hv
  exact hd.isSeparable_iff.mp ((isSeparable_range_fderiv hf).span (R := ℝ))

/-- Every real Banach space admitting a differentiable bump is Asplund. -/
theorem HasDifferentiableBump.isAsplund (h : HasDifferentiableBump E) [CompleteSpace E] :
    IsAsplund E := by
  intro S hs _
  have := hs.completeSpace_coe
  exact (h.of_isometry S.subtypeₗᵢ).separableSpace_dual

end TopologyByExample.Banach
