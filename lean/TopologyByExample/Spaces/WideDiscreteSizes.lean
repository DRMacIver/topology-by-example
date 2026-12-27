/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteDensity
public import TopologyByExample.Spaces.WideDiscreteBeta
public import TopologyByExample.Spaces.WideDiscreteLogarithm
public import TopologyByExample.Spaces.WideDiscreteInstances
public import TopologyByExample.Theorems.BelowMeasurable

/-!
# Cardinality, weight and density at three exponents

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal Cardinals

variable {I X : Type} [Infinite I] [TopologicalSpace X] [T2Space X] [Nontrivial X]
  [SecondCountableTopology X]

theorem weight_small (hi : #I ≤ 𝔠) : WeightAtMostContinuum (I → X) :=
  weight_le_continuum_iff.mp ((weight_eq I X).trans_le hi)

theorem weight_large (hi : #I = 2 ^ 𝔠) : ¬WeightAtMostContinuum (I → X) :=
  fun h ↦ (cantor 𝔠).not_ge ((hi.symm.trans (weight_eq I X).symm).trans_le
    (weight_le_continuum_iff.mpr h))

omit [T2Space X] in
theorem density_large (hi : #I = 2 ^ 𝔠) : density (I → X) ≤ 𝔠 :=
  dense_of_small aleph0_le_continuum hi.le

theorem larger : ¬ #(I → X) < 𝔠 := by
  rw [card]
  exact not_lt.mpr (two_power_aleph0.ge.trans (power_le_power_left two_ne_zero (aleph0_le_mk I)))

theorem card_first (hi : #I = ℵ₁) : #(I → X) = 2 ^ ℵ₁ := by rw [card, hi]

theorem first_le (hi : #I = ℵ₁) :
    #(I → X) ≤ 𝔠 ↔ 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 := by
  rw [card_first hi]
  exact ⟨fun h ↦ h.antisymm (two_power_aleph0.ge.trans
    (power_le_power_left two_ne_zero aleph0_lt_aleph_one.le)), Eq.le⟩

theorem first_strict (hi : #I = ℵ₁) : ¬ #(I → X) = ℵ₁ := by
  rw [card_first hi]
  exact (cantor _).ne'

theorem first_ch (hi : #I = ℵ₁) (ch : Cardinal.continuum.{0} = ℵ₁) :
    #(I → X) = 2 ^ 𝔠 := by rw [card_first hi, ch]

theorem first_less (hi : #I = ℵ₁) (h : 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠) :
    #(I → X) < 2 ^ 𝔠 := by
  rw [card_first hi, h]
  exact cantor _

theorem card_c (hi : #I = 𝔠) : #(I → X) = 2 ^ 𝔠 := by rw [card, hi]

theorem huge (hi : #I = 2 ^ 𝔠) : ¬ #(I → X) ≤ 2 ^ 𝔠 := by
  rw [card, hi]
  exact (cantor _).not_ge

theorem below (hi : #I = 2 ^ 𝔠) : BelowMeasurable (I → X) :=
  BelowMeasurable.double_power (by rw [card, hi])

theorem beta_first (hi : #I = ℵ₁) : ContainsBetaNat (I → X) ↔ Cardinal.continuum.{0} = ℵ₁ := by
  rw [beta_iff, hi]
  exact ⟨fun h ↦ h.antisymm aleph_one_le_continuum, Eq.le⟩

end TopologyByExample.WideDiscrete
