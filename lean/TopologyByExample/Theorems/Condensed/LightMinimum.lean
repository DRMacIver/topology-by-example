/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.LightDiscrete
public import TopologyByExample.Theorems.CompactTests.ProbeWeightExamples

/-!
# Weights of compacta with discrete light condensation

The compactum βℕ supplies a witness. The minimum over all such infinite
compacta is also a lower bound for the least weight of a probe with infinite
image in any Hausdorff space with discrete light condensation. At a minimising
compactum the two weights agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Cardinals

namespace TopologyByExample.CondensedTopology.Weight

universe u

variable {X : Type u} [TopologicalSpace X]

/-- βℕ has discrete light condensation, since its least probe weight is uncountable. -/
theorem isDiscrete_betaNat : (TopCat.of (Ultrafilter ℕ)).toLightCondSet.IsDiscrete := by
  rw [Light.isDiscrete_iff_no_sequence, ← leastWeight_eq_aleph0_iff hasProbe_betaNat,
    leastWeight_betaNat]
  exact aleph0_lt_continuum.ne'

/-- Weights of infinite compact Hausdorff spaces with discrete light condensation. -/
def lightDiscreteWeights : Set Cardinal.{u} :=
  {κ | ∃ (K : Type u) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧
    Infinite K ∧ (TopCat.of K).toLightCondSet.IsDiscrete ∧ weight K = κ}

/-- The weight of βℕ belongs to the family in the base universe. -/
theorem continuum_mem_lightDiscreteWeights : 𝔠 ∈ lightDiscreteWeights.{0} :=
  ⟨Ultrafilter ℕ, inferInstance, inferInstance, inferInstance,
    Infinite.of_injective _ Ultrafilter.pure_injective, isDiscrete_betaNat, weight_betaNat⟩

/-- Lifting the carrier of βℕ supplies a witness in any universe. -/
theorem lightDiscreteWeights_nonempty : lightDiscreteWeights.{u}.Nonempty := by
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  exact ⟨_, ULift.{u} (Ultrafilter ℕ), inferInstance, inferInstance, inferInstance, inferInstance,
    Light.isDiscrete_of_injective continuous_uliftDown ULift.down_injective isDiscrete_betaNat, rfl⟩

/-- Minimum weight of an infinite compact Hausdorff space with discrete light condensation. -/
def lightMinimum : Cardinal.{u} :=
  sInf lightDiscreteWeights

/-- This minimum is attained. -/
theorem isLeast_lightMinimum : IsLeast lightDiscreteWeights.{u} lightMinimum :=
  isLeast_csInf lightDiscreteWeights_nonempty

/-- For a Hausdorff target with discrete light condensation, each probe with
infinite image has weight at least the minimum over compacta. -/
theorem lightMinimum_le_leastWeight [T2Space X] (h : HasProbe X)
    (hd : (TopCat.of X).toLightCondSet.IsDiscrete) : lightMinimum ≤ leastWeight h := by
  obtain ⟨A, hc, hi, hw⟩ := (isLeast_compact_weights h).1
  exact isLeast_lightMinimum.2 ⟨A, inferInstance, isCompact_iff_compactSpace.mp hc, inferInstance,
    hi.to_subtype, Light.isDiscrete_of_injective continuous_subtypeVal Subtype.val_injective hd,
    hw⟩

/-- The smallest examples attain equality between the global minimum,
the least weight of a probe with infinite image and the weight of the space. -/
theorem leastWeight_eq_lightMinimum [CompactSpace X] [T2Space X] [Infinite X]
    (hd : (TopCat.of X).toLightCondSet.IsDiscrete) (hw : weight X = lightMinimum) :
    leastWeight (X := X) ⟨_, hasProbeAtMost_weight X⟩ = lightMinimum :=
  le_antisymm ((leastWeight_le_weight _).trans_eq hw) (lightMinimum_le_leastWeight _ hd)

/-- The minimum is also the least uncountable value of the probe invariant
among Hausdorff targets. -/
theorem isLeast_uncountable_probe_weights :
    IsLeast {κ : Cardinal.{u} | ℵ₀ < κ ∧ ∃ (K : Type u) (_ : TopologicalSpace K) (_ : T2Space K)
      (h : HasProbe K), leastWeight h = κ} lightMinimum := by
  constructor
  · obtain ⟨K, _, _, _, _, hd, hw⟩ := isLeast_lightMinimum.{u}.1
    have he := leastWeight_eq_lightMinimum hd hw
    exact ⟨(aleph0_lt_leastWeight _ (Light.isDiscrete_iff_no_sequence.mp hd)).trans_eq he,
      K, inferInstance, inferInstance, _, he⟩
  · rintro _ ⟨hκ, K, _, _, h, rfl⟩
    exact lightMinimum_le_leastWeight h
      (Light.isDiscrete_iff_no_sequence.mpr fun hs ↦ hκ.ne' ((leastWeight_eq_aleph0_iff h).mpr hs))

/-- The minimum lies strictly above countable weight and at most at the continuum. -/
theorem lightMinimum_bounds : ℵ₀ < lightMinimum.{u} ∧ lightMinimum.{u} ≤ 𝔠 := by
  obtain ⟨hκ, K, _, _, h, he⟩ := isLeast_uncountable_probe_weights.{u}.1
  exact ⟨hκ, he ▸ leastWeight_le_continuum h⟩

/-- A Hausdorff example with least probe weight strictly between the endpoints
exists exactly when the light minimum is strictly below the continuum. -/
theorem exists_intermediate_iff_lightMinimum_lt_continuum :
    (∃ (X : Type u) (_ : TopologicalSpace X) (_ : T2Space X) (h : HasProbe X),
      ℵ₀ < leastWeight h ∧ leastWeight h < 𝔠) ↔ lightMinimum.{u} < 𝔠 := by
  constructor
  · rintro ⟨X, t, ht, h, hl, hu⟩
    exact (isLeast_uncountable_probe_weights.2 ⟨hl, X, t, ht, h, rfl⟩).trans_lt hu
  · intro hu
    obtain ⟨hl, X, t, ht, h, hw⟩ := isLeast_uncountable_probe_weights.{u}.1
    exact ⟨X, t, ht, h, hl.trans_eq hw.symm, hw.trans_lt hu⟩

end TopologyByExample.CondensedTopology.Weight
