/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.Transpose
import TopologyByExample.Theorems.Banach.Reflexivity.Goldstine
import TopologyByExample.Theorems.Banach.Reflexivity.Separable
import TopologyByExample.Theorems.Banach.Residual
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Tactic.Linarith

/-!
# Surjections characterized by the transpose

Separation detects the closure of the image of a closed ball using
only dual norms. A uniform lower bound for the transpose therefore
gives bounded approximate lifts and hence surjectivity for operators
with complete domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology Metric Set

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {T : E →L[ℝ] F}

/-- Dense range is equivalent to injectivity of the transpose. -/
theorem denseRange_iff_injective_transpose : DenseRange T ↔ Injective (transpose T) := by
  constructor
  · intro hd f g h
    exact ContinuousLinearMap.ext fun y ↦ hd.induction_on y
      (isClosed_eq f.continuous g.continuous) fun x ↦ DFunLike.congr_fun h x
  intro hi
  have h : Dense (Submodule.span ℝ (T.range : Set F) : Set F) := by
    refine dense_span_of_forall_dual_eq_zero fun f hf ↦ hi ?_
    rw [map_zero]
    exact ContinuousLinearMap.ext fun x ↦ hf _ ⟨x, rfl⟩
  rw [Submodule.span_eq] at h
  exact h

/-- Testing by all continuous linear functionals detects membership in
the closure of the image of a ball. -/
theorem mem_closure_image_closedBall_iff {r : ℝ} (hr : 0 ≤ r) {y : F} :
    y ∈ closure (T '' closedBall 0 r) ↔
      ∀ f : StrongDual ℝ F, f y ≤ r * ‖transpose T f‖ := by
  constructor
  · intro hy f
    have hh : T '' closedBall 0 r ⊆ {z | f z ≤ r * ‖transpose T f‖} := by
      rintro _ ⟨x, hx, rfl⟩
      rw [mul_comm]
      exact (le_abs_self _).trans ((transpose T f).le_opNorm_of_le
        (mem_closedBall_zero_iff.mp hx))
    exact closure_minimal hh (isClosed_le f.continuous continuous_const) hy
  intro h
  by_contra hn
  have hc : Convex ℝ (T '' closedBall 0 r) :=
    (convex_closedBall (0 : E) r).linear_image T.toLinearMap
  obtain ⟨f, c, hf, hfy⟩ := geometric_hahn_banach_closed_point hc.closure isClosed_closure hn
  have hm : ‖r • transpose T f‖ ≤ c := by
    refine dual_norm_le_of_forall_le _ fun x hx ↦ ?_
    have hmem : r • x ∈ closedBall (0 : E) r := by
      rw [mem_closedBall_zero_iff, norm_smul, Real.norm_eq_abs, abs_of_nonneg hr]
      exact mul_le_of_le_one_right hr hx
    have := hf (T (r • x)) (subset_closure (mem_image_of_mem T hmem))
    rw [map_smul, map_smul] at this
    exact this.le
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hr] at hm
  exact hfy.not_ge ((h f).trans hm)

/-- A lower bound on the transpose gives surjectivity for a Banach domain. -/
theorem surjective_of_isEmbedding_transpose [CompleteSpace E]
    (h : IsEmbedding (transpose T)) : Surjective T := by
  obtain ⟨C, hC⟩ := (transpose T).antilipschitz_of_isEmbedding h
  refine surjective_of_approx_lifts T (C := C) (ρ := 1 / 2) (by norm_num) fun y ↦ ?_
  by_cases hy : y = 0
  · exact ⟨0, by simp [hy]⟩
  have hm : y ∈ closure (T '' closedBall 0 (C * ‖y‖)) := by
    refine (mem_closure_image_closedBall_iff (by positivity)).mpr fun f ↦ ?_
    rw [mul_right_comm]
    exact (le_abs_self _).trans (f.le_of_opNorm_le ((transpose T).bound_of_antilipschitz hC f) y)
  obtain ⟨_, ⟨x, hx, rfl⟩, he⟩ := Metric.mem_closure_iff.mp hm _ (half_pos (norm_pos_iff.mpr hy))
  rw [dist_eq_norm] at he
  exact ⟨x, mem_closedBall_zero_iff.mp hx, by linarith⟩

/-- A bounded operator between Banach spaces is onto exactly when its
transpose is an embedding. -/
theorem surjective_iff_isEmbedding_transpose [CompleteSpace E] [CompleteSpace F] :
    Surjective T ↔ IsEmbedding (transpose T) :=
  ⟨fun h ↦ (isClosedEmbedding_transpose_of_surjective h).isEmbedding,
    surjective_of_isEmbedding_transpose⟩

end TopologyByExample.Banach
