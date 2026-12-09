/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.UniformSpace.Ascoli
public import Mathlib.Topology.MetricSpace.Equicontinuity

/-!
# Evaluating a continuous family of vectors against a vector is a compact operator

Let `X` be a compact space, `E` a complex inner product space and `φ : C(X, E)` a continuous
family of vectors. The map sending `f : E` to the continuous function `x ↦ ⟪φ x, f⟫` is a
bounded linear operator `evalCLM φ : E →L[ℂ] C(X, ℂ)`, and it is a compact operator: the image
of the unit ball consists of functions bounded by `‖φ‖` and satisfying
`‖F x - F y‖ ≤ ‖φ x - φ y‖`, a family that is equicontinuous and pointwise bounded, hence
relatively compact by the Arzelà–Ascoli theorem.

In the proof of the abelian Peter–Weyl theorem this is how convolution operators on `L²` of a
compact group are seen to be compact: such an operator is `evalCLM φ` followed by the inclusion
of continuous functions into `L²`, for a suitable `φ` built from the convolution kernel.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
  {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- The linear map `f ↦ (x ↦ ⟪φ x, f⟫)` from `E` to continuous functions on `X`. -/
noncomputable def evalLM (φ : C(X, E)) : E →ₗ[ℂ] C(X, ℂ) where
  toFun f := ⟨fun x => inner ℂ (φ x) f, φ.continuous.inner continuous_const⟩
  map_add' f g := by ext x; simp [inner_add_right]
  map_smul' c f := by ext x; simp [inner_smul_right]

/-- The bounded linear operator `f ↦ (x ↦ ⟪φ x, f⟫)` from `E` to continuous functions on the
compact space `X`, of norm at most `‖φ‖`. -/
noncomputable def evalCLM (φ : C(X, E)) : E →L[ℂ] C(X, ℂ) :=
  (evalLM φ).mkContinuous ‖φ‖ fun f => by
    refine (ContinuousMap.norm_le _ (by positivity)).mpr fun x => ?_
    calc ‖inner ℂ (φ x) f‖ ≤ ‖φ x‖ * ‖f‖ := norm_inner_le_norm _ _
      _ ≤ ‖φ‖ * ‖f‖ := by gcongr; exact φ.norm_coe_le_norm x

@[simp]
theorem evalCLM_apply (φ : C(X, E)) (f : E) (x : X) :
    evalCLM φ f x = inner ℂ (φ x) f := rfl

/-- The operator `evalCLM φ` is compact. -/
theorem isCompactOperator_evalCLM (φ : C(X, E)) : IsCompactOperator (evalCLM φ) := by
  set C := ‖φ‖
  let P : Set (X → ℂ) :=
    {F | ∀ x, ‖F x‖ ≤ C ∧ ∀ y, ‖F x - F y‖ ≤ ‖φ x - φ y‖}
  let S : Set C(X, ℂ) := {F | ∀ x, ‖F x‖ ≤ C ∧ ∀ y, ‖F x - F y‖ ≤ ‖φ x - φ y‖}
  have hPS : ContinuousMap.toFun '' S = P := by
    ext F
    constructor
    · rintro ⟨G, hG, rfl⟩
      exact hG
    · intro hF
      refine ⟨⟨F, ?_⟩, hF, rfl⟩
      refine continuous_iff_continuousAt.mpr fun x₀ => ?_
      rw [ContinuousAt, Metric.tendsto_nhds]
      intro ε hε
      have := (Metric.tendsto_nhds.mp (φ.continuous.tendsto x₀)) ε hε
      filter_upwards [this] with x hx
      rw [dist_eq_norm] at hx ⊢
      exact (hF x).2 x₀ |>.trans_lt hx
  have hPc : IsCompact P := by
    have hK : IsCompact (Set.pi univ fun _ : X => Metric.closedBall (0 : ℂ) C) :=
      isCompact_univ_pi fun _ => isCompact_closedBall _ _
    refine hK.of_isClosed_subset ?_ ?_
    · simp only [P, Set.ofPred_forall, Set.ofPred_and]
      refine isClosed_iInter fun x => IsClosed.inter ?_ (isClosed_iInter fun y => ?_)
      · exact isClosed_le (continuous_norm.comp (continuous_apply x)) continuous_const
      · exact isClosed_le
          (continuous_norm.comp ((continuous_apply x).sub (continuous_apply y)))
          continuous_const
    · intro F hF x _
      simpa using (hF x).1
  have hSc : IsCompact S := by
    refine ArzelaAscoli.isCompact_of_equicontinuous S (hPS ▸ hPc) ?_
    intro x₀
    rw [Metric.equicontinuousAt_iff_right]
    intro ε hε
    have := (Metric.tendsto_nhds.mp (φ.continuous.tendsto x₀)) ε hε
    filter_upwards [this] with x hx
    rintro ⟨F, hF⟩
    rw [dist_eq_norm]
    rw [dist_eq_norm] at hx
    calc ‖F x₀ - F x‖ ≤ ‖φ x₀ - φ x‖ := (hF x₀).2 x
      _ = ‖φ x - φ x₀‖ := norm_sub_rev _ _
      _ < ε := hx
  refine (isCompactOperator_iff_image_closedBall_subset_compact
    (evalCLM φ : E →ₗ[ℂ] C(X, ℂ)) one_pos).mpr ⟨S, hSc, ?_⟩
  rintro _ ⟨f, hf, rfl⟩
  have hf' : ‖f‖ ≤ 1 := by simpa using hf
  intro x
  refine ⟨?_, fun y => ?_⟩
  · calc ‖inner ℂ (φ x) f‖ ≤ ‖φ x‖ * ‖f‖ := norm_inner_le_norm _ _
      _ ≤ C * 1 := by gcongr; exact φ.norm_coe_le_norm x
      _ = C := mul_one _
  · change ‖inner ℂ (φ x) f - inner ℂ (φ y) f‖ ≤ _
    rw [← inner_sub_left]
    calc ‖inner ℂ (φ x - φ y) f‖ ≤ ‖φ x - φ y‖ * ‖f‖ := norm_inner_le_norm _ _
      _ ≤ ‖φ x - φ y‖ * 1 := by gcongr
      _ = ‖φ x - φ y‖ := mul_one _

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
