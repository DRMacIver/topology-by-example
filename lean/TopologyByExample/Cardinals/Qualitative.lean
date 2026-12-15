/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Density

/-!
# Qualitative consequences of cardinal computations

The inequalities here connect bounds on cardinal functions to properties
of spaces, including the equality case of the power-set bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

universe u

namespace TopologyByExample.Cardinals

variable {X : Type u}

theorem power_le_of_eq (h : #X = 2 ^ (𝔠 : Cardinal.{u})) : #X ≤ 2 ^ (𝔠 : Cardinal.{u}) := h.le

theorem power_le_of_lt (h : #X < 2 ^ (𝔠 : Cardinal.{u})) : #X ≤ 2 ^ (𝔠 : Cardinal.{u}) := h.le

theorem power_not_lt_of_eq (h : #X = 2 ^ (𝔠 : Cardinal.{u})) :
    ¬ #X < 2 ^ (𝔠 : Cardinal.{u}) := h.ge.not_gt

theorem power_eq_of_le_not_lt (h : #X ≤ 2 ^ (𝔠 : Cardinal.{u}))
    (hn : ¬ #X < 2 ^ (𝔠 : Cardinal.{u})) : #X = 2 ^ (𝔠 : Cardinal.{u}) :=
  h.antisymm (le_of_not_gt hn)

/-- Lift CH from the universe of the catalogue axioms. -/
theorem continuum_eq_aleph_one_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    (𝔠 : Cardinal.{u}) = ℵ₁ := by
  simpa using congrArg Cardinal.lift.{u, 0} ch

/-- Lift the strict inequality given by the failure of CH. -/
theorem aleph_one_lt_continuum_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    (ℵ₁ : Cardinal.{u}) < 𝔠 := by
  have hl : (ℵ₁ : Cardinal.{0}) < 𝔠 := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)
  simpa using Cardinal.lift_lt.{0, u}.mpr hl

theorem mk_eq_continuum_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = ℵ₁) : #X = 𝔠 :=
  h.trans (continuum_eq_aleph_one_of_ch ch).symm

theorem mk_eq_aleph_one_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = 𝔠) : #X = ℵ₁ :=
  h.trans (continuum_eq_aleph_one_of_ch ch)

theorem mk_lt_continuum_of_not_ch (hc : ¬ (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = ℵ₁) : #X < 𝔠 :=
  h.trans_lt (aleph_one_lt_continuum_of_not_ch hc)

variable [TopologicalSpace X]

theorem countablePiWeight_of_separable [SeparableSpace X] [CountablePiCharacter X] :
    CountablePiWeight X := by
  rw [← piWeight_eq_aleph0_iff, piWeight_eq_max_density_piCharacter,
    density_eq_aleph0_iff.mpr inferInstance, piCharacter_eq_aleph0_iff.mpr inferInstance,
    max_self]

theorem gdelta_points_of_hereditarilyLindelof [T2Space X] [HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  pseudocharacter_eq_aleph0_iff.mp
    (le_antisymm ((pseudocharacter_le_hereditaryLindelof X).trans_eq
      (hereditaryLindelof_countable_iff.mpr inferInstance)) (aleph0_le_pseudocharacter X))

theorem mk_le_continuum_of_smallDensity [T2Space X] [FirstCountableTopology X]
    (hd : density X ≤ (𝔠 : Cardinal.{u})) : #X ≤ (𝔠 : Cardinal.{u}) :=
  (mk_le_card X).trans (card_le_continuum_of_density_le_continuum_of_character_le_aleph0 hd
    (character_eq_aleph0_iff.mpr inferInstance).le)

theorem density_le_continuum_of_smallWeight [WeightAtMostContinuum X] :
    density X ≤ (𝔠 : Cardinal.{u}) :=
  (density_le_weight X).trans (weight_le_continuum_iff.mpr inferInstance)

end TopologyByExample.Cardinals
