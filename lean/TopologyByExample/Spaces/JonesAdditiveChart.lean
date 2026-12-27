/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveTangents
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Analytic charts for regular level sets

Straighten one scalar equation by a map with derivative equal to the
identity. Restricting its local inverse to the kernel gives a chart
defined on a space of smaller dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem unit_value {ℓ : E →L[ℝ] ℝ} (h : ℓ ≠ 0) : ∃ w, ℓ w = 1 := by
  have : ∃ w, ℓ w ≠ 0 := by
    by_contra! hn
    exact h (ContinuousLinearMap.ext hn)
  obtain ⟨v, hv⟩ := this
  exact ⟨(ℓ v)⁻¹ • v, by rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hv]⟩

private theorem straighten {a : E → ℝ} {x : E}
    (ha : ContDiffAt ℝ ω a x) (hd : fderiv ℝ a x ≠ 0) :
    ∃ Φ : E → E, ContDiffAt ℝ ω Φ x ∧
      HasFDerivAt Φ (ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E) x ∧
      ∀ y, a y = 0 → Φ y ∈ (fderiv ℝ a x).ker := by
  let ℓ := fderiv ℝ a x
  obtain ⟨w, hw⟩ := unit_value hd
  change ℓ w = 1 at hw
  refine ⟨fun y ↦ y + (a y - ℓ y) • w,
    contDiffAt_id.add ((ha.sub ℓ.contDiff.contDiffAt).smul contDiffAt_const), ?_, ?_⟩
  · have h : HasFDerivAt a ℓ x := (ha.differentiableAt (by simp)).hasFDerivAt
    simpa using! (hasFDerivAt_id (𝕜 := ℝ) x).add ((h.sub ℓ.hasFDerivAt).smul_const w)
  intro y hy
  change ℓ (y + (a y - ℓ y) • w) = 0
  simp [map_add, map_smul, hy, hw]

/-- A regular analytic equation vanishing on a set gives an analytic
parametrization of that set near the point. -/
theorem chart [FiniteDimensional ℝ E] {a : E → ℝ} {S : Set E} {x : E}
    (ha : ContDiffAt ℝ ω a x) (hz : ∀ y ∈ S, a y = 0) (hd : fderiv ℝ a x ≠ 0) :
    ∃ (ψ : (fderiv ℝ a x).ker → E) (V : Set E), V ∈ 𝓝 x ∧
      S ∩ V ⊆ ψ '' {z | ψ z ∈ S ∧ ContDiffAt ℝ ω ψ z} := by
  let := FiniteDimensional.completeSpace ℝ E
  obtain ⟨Φ, hΦ, hD, hker⟩ := straighten ha hd
  have hi := hΦ.hasStrictFDerivAt hD (by simp)
  let u := hΦ.localInverse hD (by simp)
  have hu : ContDiffAt ℝ ω u (Φ x) := hΦ.to_localInverse hD (by simp)
  have hv : ∀ᶠ y in 𝓝 x, u (Φ y) = y ∧ ContDiffAt ℝ ω u (Φ y) :=
    (HasStrictFDerivAt.eventually_left_inverse hi).and
      (hΦ.continuousAt.eventually (hu.eventually (by simp)))
  let ι := (fderiv ℝ a x).ker.subtypeL
  refine ⟨u ∘ ι, _, hv, ?_⟩
  rintro y ⟨hy, he, hu'⟩
  let z : (fderiv ℝ a x).ker := ⟨Φ y, hker y (hz y hy)⟩
  have he' : (u ∘ ι) z = y := he
  refine ⟨z, ⟨he'.symm ▸ hy, ?_⟩, he'⟩
  exact hu'.comp z ι.contDiff.contDiffAt

end TopologyByExample.JonesAdditive
