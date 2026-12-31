/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSampling.Sampling
public import Mathlib.Order.Filter.Ultrafilter.Defs
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Basic
import Mathlib.MeasureTheory.Function.L2Space

/-!
# Weak limits of events along an ultrafilter

The probabilities of the intersections of a fixed event with the events `A η` converge along an
ultrafilter, and the limit is the integral of a function with values in `[0, 1]`. For families of
events these functions add up like conditional probabilities of patterns.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Sampling

open MeasureTheory Filter
open scoped Topology InnerProductSpace

variable {X ι H : Type*} {mS m0 : MeasurableSpace X} {μ : Measure X} [IsProbabilityMeasure μ]

private theorem exists_weak_limit (𝒰 : Ultrafilter H) {A : H → Set X}
    (hA : ∀ η, MeasurableSet (A η)) : ∃ g : X → ℝ, Integrable g μ ∧ 0 ≤ᵐ[μ] g ∧ g ≤ᵐ[μ] 1 ∧
      ∀ C, MeasurableSet C → Tendsto (fun η ↦ μ.real (C ∩ A η)) 𝒰 (𝓝 (∫ x in C, g x ∂μ)) := by
  let v (η : H) : Lp ℝ 2 μ := indicatorConstLp 2 (hA η) (measure_ne_top μ _) 1
  let φ (η : H) : WeakDual ℝ (Lp ℝ 2 μ) :=
    StrongDual.toWeakDual (InnerProductSpace.toDual ℝ _ (v η))
  have hφ (η : H) : φ η ∈ WeakDual.toStrongDual ⁻¹'
      Metric.closedBall (0 : StrongDual ℝ (Lp ℝ 2 μ)) 1 := by
    rw [Set.mem_preimage, mem_closedBall_zero_iff]
    change ‖InnerProductSpace.toDual ℝ _ (v η)‖ ≤ 1
    rw [LinearIsometryEquiv.norm_map, norm_indicatorConstLp (by norm_num) (by norm_num), norm_one,
      one_mul]
    exact Real.rpow_le_one measureReal_nonneg measureReal_le_one (by norm_num)
  obtain ⟨ψ, -, hψ⟩ := (WeakDual.isCompact_closedBall (𝕜 := ℝ)
    (0 : StrongDual ℝ (Lp ℝ 2 μ)) 1).ultrafilter_le_nhds (𝒰.map φ)
    (le_principal_iff.mpr (mem_map.mpr (univ_mem' hφ)))
  let g : Lp ℝ 2 μ := (InnerProductSpace.toDual ℝ _).symm (WeakDual.toStrongDual ψ)
  have hg : Integrable g μ := (Lp.memLp g).integrable (by norm_num)
  have hlim (C : Set X) (hC : MeasurableSet C) :
      Tendsto (fun η ↦ μ.real (C ∩ A η)) 𝒰 (𝓝 (∫ x in C, g x ∂μ)) := by
    have h : Tendsto (fun η ↦ φ η (indicatorConstLp 2 hC (measure_ne_top μ _) (1 : ℝ))) 𝒰
        (𝓝 (ψ (indicatorConstLp 2 hC (measure_ne_top μ _) (1 : ℝ)))) :=
      ((WeakDual.continuous_eval continuous_id _).tendsto ψ).comp hψ
    have h1 (η : H) : φ η (indicatorConstLp 2 hC (measure_ne_top μ _) (1 : ℝ)) =
        μ.real (C ∩ A η) := by
      change ⟪v η, indicatorConstLp 2 hC (measure_ne_top μ _) (1 : ℝ)⟫_ℝ = _
      rw [L2.real_inner_indicatorConstLp_one_indicatorConstLp_one, Set.inter_comm]
    have h2 : ψ (indicatorConstLp 2 hC (measure_ne_top μ _) (1 : ℝ)) = ∫ x in C, g x ∂μ := by
      have : ψ (indicatorConstLp 2 hC (measure_ne_top μ _) (1 : ℝ)) =
          ⟪g, indicatorConstLp 2 hC (measure_ne_top μ _) (1 : ℝ)⟫_ℝ := by
        rw [InnerProductSpace.toDual_symm_apply]
        rfl
      rw [this, real_inner_comm, L2.inner_indicatorConstLp_one]
    simpa only [h1, h2] using h
  refine ⟨g, hg, ?_, ?_, hlim⟩
  · exact ae_nonneg_of_forall_setIntegral_nonneg hg fun C hC _ ↦
      ge_of_tendsto' (hlim C hC) fun _ ↦ measureReal_nonneg
  · refine ae_le_of_forall_setIntegral_le hg (integrable_const 1) fun C hC _ ↦ ?_
    refine (le_of_tendsto' (hlim C hC) fun _ ↦ measureReal_mono Set.inter_subset_left).trans ?_
    simp

/-- Two functions which are measurable for a `σ`-algebra, with the same integrals over its members,
agree almost everywhere. -/
private theorem ae_eq_of_setIntegral (hm : mS ≤ m0) {u v : X → ℝ} (hu : Measurable[mS] u)
    (hv : Measurable[mS] v) (hui : Integrable u μ) (hvi : Integrable v μ)
    (h : ∀ C, MeasurableSet[mS] C → ∫ x in C, u x ∂μ = ∫ x in C, v x ∂μ) : u =ᵐ[μ] v :=
  ae_eq_of_forall_setIntegral_eq_of_sigmaFinite' hm (fun _ _ _ ↦ hui.integrableOn)
    (fun _ _ _ ↦ hvi.integrableOn) (fun C hC _ ↦ h C hC) hu.aestronglyMeasurable
    hv.aestronglyMeasurable

/-- The probabilities of the patterns of a family of events converge along an ultrafilter to the
integrals of functions which add up like conditional probabilities. -/
theorem exists_patternDensity [DecidableEq ι] (hm : mS ≤ m0) (𝒰 : Ultrafilter H)
    {e : ι → H → Set X} (he : ∀ ζ η, MeasurableSet (e ζ η)) :
    ∃ f : Finset ι → Finset ι → X → ℝ, IsPatternDensity μ mS f ∧
      ∀ s t C, MeasurableSet[mS] C → Tendsto (fun η ↦ μ.real (C ∩ pat (e · η) s t)) 𝒰
        (𝓝 (∫ x in C, f s t x ∂μ)) := by
  have hpm (s t : Finset ι) (η : H) : MeasurableSet (pat (e · η) s t) :=
    measurableSet_pat (fun ζ _ ↦ he ζ η) s
  choose g hgi hg0 hg1 hg using fun s t ↦ exists_weak_limit (μ := μ) 𝒰 (hpm s t)
  let f (s t : Finset ι) (x : X) : ℝ := max 0 (min 1 ((μ[g s t | mS]) x))
  have hfm (s t : Finset ι) : Measurable[mS] (f s t) :=
    measurable_const.max (measurable_const.min stronglyMeasurable_condExp.measurable)
  have hfg (s t : Finset ι) : f s t =ᵐ[μ] μ[g s t | mS] := by
    have h0 : 0 ≤ᵐ[μ] μ[g s t | mS] := condExp_nonneg (hg0 s t)
    have h1 : μ[g s t | mS] ≤ᵐ[μ] μ[(fun _ ↦ 1 : X → ℝ) | mS] :=
      condExp_mono (hgi s t) (integrable_const 1) (hg1 s t)
    rw [condExp_const hm] at h1
    filter_upwards [h0, h1] with x h0 h1
    simp only [f]
    rw [min_eq_right h1, max_eq_right (by simpa using h0)]
  have hfi (s t : Finset ι) : Integrable (f s t) μ := integrable_condExp.congr (hfg s t).symm
  have hlim (s t : Finset ι) (C : Set X) (hC : MeasurableSet[mS] C) :
      Tendsto (fun η ↦ μ.real (C ∩ pat (e · η) s t)) 𝒰 (𝓝 (∫ x in C, f s t x ∂μ)) := by
    rw [integral_congr_ae (ae_restrict_of_ae (hfg s t)), setIntegral_condExp hm (hgi s t) hC]
    exact hg s t C (hm _ hC)
  refine ⟨f, ⟨hfm, fun _ _ _ ↦ le_max_left _ _, fun _ _ _ ↦ max_le zero_le_one (min_le_left _ _),
    ?_, fun t s hs ξ hξ ↦ ?_⟩, hlim⟩
  · refine ae_eq_of_setIntegral hm (hfm _ _) measurable_const (hfi _ _) (integrable_const 1)
      fun C hC ↦ tendsto_nhds_unique (hlim ∅ ∅ C hC) (tendsto_const_nhds.congr fun η ↦ ?_)
    have : pat (e · η) ∅ ∅ = Set.univ := Set.eq_univ_of_forall fun x ζ hζ ↦ by simp at hζ
    rw [this, Set.inter_univ]
    simp
  · refine ae_eq_of_setIntegral hm (hfm _ _) ((hfm _ _).add (hfm _ _)) (hfi _ _)
      ((hfi _ _).add (hfi _ _)) fun C hC ↦ ?_
    rw [integral_add (hfi _ _).integrableOn (hfi _ _).integrableOn]
    refine tendsto_nhds_unique (hlim s t C hC) (((hlim _ _ C hC).add (hlim _ _ C hC)).congr
      fun η ↦ ?_)
    have hξs : ξ ∉ s := fun h ↦ hξ (hs h)
    rw [← measureReal_union _ ((hm _ hC).inter (hpm _ _ η))]
    · congr 1
      ext x
      simp only [pat, Set.mem_union, Set.mem_inter_iff, Set.mem_ofPred, Finset.mem_insert,
        forall_eq_or_imp, true_or, iff_true, hξs, iff_false]
      have h1 : (∀ ζ ∈ t, x ∈ e ζ η ↔ ζ = ξ ∨ ζ ∈ s) ↔ ∀ ζ ∈ t, x ∈ e ζ η ↔ ζ ∈ s :=
        forall₂_congr fun ζ hζ ↦ by
          have : ζ ≠ ξ := fun h ↦ hξ (h ▸ hζ)
          simp [this]
      rw [h1]
      tauto
    · refine Set.disjoint_left.mpr fun x hx hx' ↦ ?_
      have h1 := (hx.2 ξ (Finset.mem_insert_self _ _)).mpr (Finset.mem_insert_self _ _)
      exact hξs ((hx'.2 ξ (Finset.mem_insert_self _ _)).mp h1)

end TopologyByExample.Forcing.Sampling
