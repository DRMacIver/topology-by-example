/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Nikodym
public import TopologyByExample.OpenProblems.Resolved.NullFunctionals
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact

/-!
# The Grothendieck and Nikodým properties of the space of ultrafilters

Restriction to the principal ultrafilters identifies the continuous functions on the space of
ultrafilters on the natural numbers with the bounded sequences. Therefore the space of ultrafilters
has the Nikodým property, and the space of convergent sequences is not a quotient of its space of
continuous functions. These are theorems of Nikodým and Grothendieck.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Filter Topology
open scoped BoundedContinuousFunction OnePoint

namespace TopologyByExample.OpenProblems.Resolved.BetaNatOperators

/-- The restriction of a continuous function to the principal ultrafilters. -/
noncomputable def restrFun (f : C(Ultrafilter ℕ, ℝ)) : ℕ →ᵇ ℝ :=
  BoundedContinuousFunction.ofNormedAddCommGroup (fun n ↦ f (pure n))
    continuous_of_discreteTopology ‖f‖ fun _ ↦ f.norm_coe_le_norm _

/-- Restriction of continuous functions to the principal ultrafilters. -/
noncomputable def restr : C(Ultrafilter ℕ, ℝ) →ₗᵢ[ℝ] (ℕ →ᵇ ℝ) where
  toFun := restrFun
  map_add' f g := by ext; rfl
  map_smul' c f := by ext; rfl
  norm_map' f := by
    change ‖restrFun f‖ = ‖f‖
    refine le_antisymm ((BoundedContinuousFunction.norm_le (norm_nonneg f)).2
      fun n ↦ f.norm_coe_le_norm _) ((ContinuousMap.norm_le _ (norm_nonneg _)).2 fun x ↦ ?_)
    refine denseRange_pure.induction_on (p := fun x ↦ ‖f x‖ ≤ ‖restrFun f‖) x
      (isClosed_le (f.continuous.norm) continuous_const) fun n ↦ ?_
    exact (restrFun f).norm_coe_le_norm n

theorem restr_apply (f : C(Ultrafilter ℕ, ℝ)) (n : ℕ) : restr f n = f (pure n) := rfl

theorem restr_surjective : Function.Surjective restr := by
  intro g
  let g' : ℕ → Icc (-‖g‖) ‖g‖ := fun n ↦ ⟨g n, abs_le.1 (g.norm_coe_le_norm n)⟩
  refine ⟨⟨fun u ↦ (Ultrafilter.extend g' u : Icc (-‖g‖) ‖g‖).val,
    continuous_subtypeVal.comp (continuous_ultrafilter_extend g')⟩, ?_⟩
  ext n
  exact congrArg Subtype.val (congrFun (ultrafilter_extend_extends g') n)

/-- The continuous functions on the space of ultrafilters are the bounded sequences. -/
noncomputable def restrEquiv : C(Ultrafilter ℕ, ℝ) ≃ₗᵢ[ℝ] (ℕ →ᵇ ℝ) :=
  LinearIsometryEquiv.ofSurjective restr restr_surjective

theorem restrEquiv_apply (f : C(Ultrafilter ℕ, ℝ)) (n : ℕ) : restrEquiv f n = f (pure n) := rfl

/-- The space of ultrafilters on the natural numbers has the Nikodým property. -/
theorem isNikodymCK : Opit2Ch38To55.IsNikodymCK (Ultrafilter ℕ) := by
  classical
  intro μ hμ
  let ν (n : ℕ) : (ℕ →ᵇ ℝ) →L[ℝ] ℝ :=
    (μ n).comp (restrEquiv.symm.toContinuousLinearEquiv : (ℕ →ᵇ ℝ) →L[ℝ] C(Ultrafilter ℕ, ℝ))
  have hν (n) (f : C(Ultrafilter ℕ, ℝ)) : ν n (restrEquiv f) = μ n f :=
    congrArg (μ n) (restrEquiv.symm_apply_apply f)
  obtain ⟨M, hM⟩ := nikodym (μ := ν) fun A ↦ by
    let U : Set (Ultrafilter ℕ) := {u | A ∈ u}
    have hU : IsClopen U := ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
    let f : C(Ultrafilter ℕ, ℝ) := ⟨U.indicator 1, by
      exact (continuous_const (y := (1 : ℝ))).indicator fun x hx ↦ by
        rw [hU.frontier_eq] at hx
        exact absurd hx (notMem_empty x)⟩
    have hf (x : Ultrafilter ℕ) : f x = U.indicator 1 x := rfl
    obtain ⟨B, hB⟩ := hμ U hU f fun x ↦
      ⟨fun h ↦ by rw [hf, indicator_of_mem h, Pi.one_apply],
        fun h ↦ by rw [hf, indicator_of_notMem h]⟩
    refine ⟨B, fun n ↦ ?_⟩
    have h1 : restrEquiv f = ind A := by
      ext n
      rw [restrEquiv_apply, hf]
      by_cases hn : n ∈ A
      · rw [ind_of_mem hn, indicator_of_mem (show pure n ∈ U from hn), Pi.one_apply]
      · rw [ind_of_notMem hn, indicator_of_notMem (show pure n ∉ U from hn)]
    rw [← h1, hν]
    exact hB n
  refine ⟨M, fun n f hf ↦ ?_⟩
  rw [← hν]
  exact hM n (restrEquiv f) fun k ↦ hf (pure k)

/-- There is no bounded linear surjection of the bounded sequences onto the convergent
sequences. -/
theorem not_surjective (Ψ : (ℕ →ᵇ ℝ) →L[ℝ] C(OnePoint ℕ, ℝ)) : ¬ Function.Surjective Ψ := by
  classical
  intro hΨ
  obtain ⟨C, hC, hpre⟩ := Ψ.exists_preimage_norm_le hΨ
  let φ (n : ℕ) : (ℕ →ᵇ ℝ) →L[ℝ] ℝ :=
    ((ContinuousMap.evalCLM ℝ (n : OnePoint ℕ) : C(OnePoint ℕ, ℝ) →L[ℝ] ℝ) -
      ContinuousMap.evalCLM ℝ ∞).comp Ψ
  have hφ (n) (f) : φ n f = Ψ f n - Ψ f ∞ := rfl
  refine not_pointwise_null (φ := φ) (M := 2 * ‖Ψ‖ + 1) (C := C) (by positivity) hC
    (fun n ↦ ?_) (fun ε I ↦ ?_) fun f ↦ ?_
  · refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun f ↦ ?_
    rw [hφ]
    have h1 := (Ψ f).norm_coe_le_norm n
    have h2 := (Ψ f).norm_coe_le_norm ∞
    have h3 := Ψ.le_opNorm f
    have h4 := norm_sub_le (Ψ f n) (Ψ f ∞)
    have h5 := norm_nonneg f
    linarith
  · let y : ℕ → ℝ := fun n ↦ if n ∈ I then sg (ε n) else 0
    have hy : Tendsto y atTop (𝓝 0) := by
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_gt_atTop (I.sup id)] with n hn
      exact (ite_eq_right fun h ↦ absurd (Finset.le_sup (f := id) h) (not_le.2 hn)).symm
    let Y : C(OnePoint ℕ, ℝ) := OnePoint.continuousMapMkNat y 0 hy
    have hY1 (n : ℕ) : Y n = y n := rfl
    have hY2 : Y ∞ = 0 := rfl
    have hY : ‖Y‖ ≤ 1 := (ContinuousMap.norm_le _ zero_le_one).2 fun x ↦ by
      induction x using OnePoint.rec with
      | infty => rw [hY2, norm_zero]; exact zero_le_one
      | coe n =>
        rw [hY1, Real.norm_eq_abs]
        by_cases h : n ∈ I
        · simp only [y, h, ite_true, abs_sg, le_refl]
        · simp only [y, h, ite_false, abs_zero, zero_le_one]
    obtain ⟨f, hf, hfC⟩ := hpre Y
    refine ⟨f, fun k ↦ (f.norm_coe_le_norm k).trans (hfC.trans
      (mul_le_of_le_one_right hC.le hY)), fun i hi ↦ ?_⟩
    rw [hφ, hf, hY1, hY2, sub_zero]
    simp only [y, hi, ite_true]
  · have h1 : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 ∞) := by
      rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
      exact OnePoint.tendsto_coe_infty
    have h2 := (((Ψ f).continuous.tendsto ∞).comp h1).sub_const (Ψ f ∞)
    rw [sub_self] at h2
    exact h2

/-- The space of ultrafilters on the natural numbers has the Grothendieck property. -/
theorem isGrothendieckCK : Opit2Ch38To55.IsGrothendieckCK (Ultrafilter ℕ) := by
  rintro ⟨T, ⟨hadd, hmul, M, -, hM⟩, hsurj⟩
  let L : C(Ultrafilter ℕ, ℝ) →ₗ[ℝ] C(OnePoint ℕ, ℝ) :=
    { toFun := T
      map_add' := fun f g ↦ ContinuousMap.ext (hadd f g)
      map_smul' := fun c f ↦ ContinuousMap.ext (hmul c f) }
  let L' : C(Ultrafilter ℕ, ℝ) →L[ℝ] C(OnePoint ℕ, ℝ) := L.mkContinuous M fun f ↦ by
    have h1 := hM f ‖f‖ (norm_nonneg f) f.norm_coe_le_norm
    exact (ContinuousMap.norm_le _ ((abs_nonneg _).trans (h1 ∞))).2 h1
  refine not_surjective (L'.comp
    (restrEquiv.symm.toContinuousLinearEquiv : (ℕ →ᵇ ℝ) →L[ℝ] C(Ultrafilter ℕ, ℝ))) ?_
  exact hsurj.comp restrEquiv.symm.surjective

end TopologyByExample.OpenProblems.Resolved.BetaNatOperators

end
