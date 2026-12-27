/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Positive
public import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real

/-!
# Representation by two finite regular measures

On a compact Hausdorff space each bounded real functional on C(K)
is represented by integration against the difference of two finite
regular measures. Use the positive decomposition and apply the real
Riesz–Markov–Kakutani theorem to both terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open MeasureTheory
open scoped CompactlySupported

namespace TopologyByExample.Banach

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [MeasurableSpace K] [BorelSpace K]

/-- Representation of a positive linear functional on C(K,ℝ). -/
theorem exists_integral_positive (P : C(K, ℝ) →ₚ[ℝ] ℝ) :
    ∃ μ : Measure K, μ.Regular ∧ IsFiniteMeasure μ ∧ ∀ f, P f = ∫ x, f x ∂μ := by
  let Q : C_c(K, ℝ) →ₚ[ℝ] ℝ :=
    { toFun := fun f ↦ P f.toContinuousMap
      map_add' := fun f g ↦ map_add P f.toContinuousMap g.toContinuousMap
      map_smul' := fun c f ↦ map_smul P c f.toContinuousMap
      monotone' := fun _ _ h ↦ P.monotone h }
  refine ⟨RealRMK.rieszMeasure Q, inferInstance, inferInstance, fun f ↦ ?_⟩
  exact (RealRMK.integral_rieszMeasure Q
    (CompactlySupportedContinuousMap.continuousMapEquiv f)).symm

/-- A bounded real functional on C(K) is a difference of integrals
against finite regular Borel measures. -/
theorem exists_integral_sub_integral (φ : StrongDual ℝ C(K, ℝ)) :
    ∃ μ ν : Measure K, μ.Regular ∧ ν.Regular ∧ IsFiniteMeasure μ ∧ IsFiniteMeasure ν ∧
      ∀ f, φ f = (∫ x, f x ∂μ) - ∫ x, f x ∂ν := by
  obtain ⟨P, Q, h⟩ := exists_positive_sub_positive φ
  obtain ⟨μ, hm, hμ, hp⟩ := exists_integral_positive P
  obtain ⟨ν, hn, hν, hq⟩ := exists_integral_positive Q
  exact ⟨μ, ν, hm, hn, hμ, hν, fun f ↦ by rw [h, hp, hq]⟩

end TopologyByExample.Banach
