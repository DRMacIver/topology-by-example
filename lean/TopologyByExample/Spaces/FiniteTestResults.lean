/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestRelations
public import TopologyByExample.Spaces.FiniteTestNamed
public import TopologyByExample.Spaces.FiniteTestCubes
public import TopologyByExample.Spaces.FiniteTestCriterion
public import TopologyByExample.Spaces.FiniteTestMetacompact
public import TopologyByExample.Spaces.FiniteTestSubpara
public import TopologyByExample.Spaces.FiniteTestHereditary

/-!
# Finite test spaces and their invariants

The height parameter provides the countable levels. The test and
label sets determine the sizes of the basic neighbourhood systems,
the whole space and its large discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set TopologicalSpace Cardinal Cardinals

variable (D : Data)

open Space

theorem tip_profile :
    IsClosed D.tips ∧ IsDiscrete D.tips ∧ #D.tips = #D.Y :=
  ⟨D.closed_tips, D.discrete_tips, D.cardinality_tips⟩

theorem basic_cases [Nonempty D.Y] :
    (CountablyTightSpace D.Space ↔ Countable D.I) ∧
    (FirstCountableTopology D.Space ↔ Countable D.I) ∧
    (MetrizableSpace D.Space ↔ Countable D.I) :=
  ⟨D.tight_iff, D.first_iff, D.metrizable_iff⟩

theorem invariants [Nonempty D.I] [Nonempty D.K] [Nonempty D.Y] :
    #D.Space = D.width ∧ density D.Space = D.width ∧
    cellularity D.Space = D.width ∧ spread D.Space = D.width ∧
    extent D.Space = D.width ∧ hereditaryDensity D.Space = D.width ∧
    lindelofDegree D.Space = D.width ∧ hereditaryLindelof D.Space = D.width ∧
    weight D.Space = D.width ∧ piWeight D.Space = D.width ∧
    networkWeight D.Space = D.width ∧ character D.Space = D.length ∧
    tightness D.Space = D.length :=
  ⟨D.cardinality, D.density_eq, D.cellularity_eq, D.spread_eq, D.extent_eq,
    D.hereditaryDensity_eq, D.lindelofDegree_eq, D.hereditaryLindelof_eq,
    D.weight_eq, D.piWeight_eq, D.networkWeight_eq, D.character_eq, D.tightness_eq⟩

theorem ultraparacompact (h : Countable D.Y) : UltraparacompactSpace D.Space :=
  D.ultra_of_separates (D.separates_of_countable h)

theorem compact_open_of_large [Nonempty D.Y] [Nonempty D.I] (h : Uncountable D.I) :
    CompactOpenHomeoGroup D.Space := D.compact_open.mpr h

theorem power_lower (h : D.width = 2 ^ (ℵ₁ : Cardinal.{0})) : 𝔠 ≤ D.width := by
  rw [h, ← two_power_aleph0]
  exact power_le_power_left (by simp) aleph0_lt_aleph_one.le

theorem width_ch [Nonempty D.I] [Nonempty D.K] (h : D.width = ℵ₁)
    (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : #D.Space = 𝔠 :=
  (D.size_eq h).trans hc.symm

theorem width_no_ch [Nonempty D.I] [Nonempty D.K] (h : D.width = ℵ₁)
    (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #D.Space ≠ 𝔠 :=
  fun he ↦ hc (he.symm.trans (D.size_eq h))

theorem closed_ch [Nonempty D.I] [Nonempty D.K] (h : D.width = ℵ₁)
    (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ A : Set D.Space, IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A :=
  D.closed_discrete (hc.trans h.symm).le

theorem not_closed_no_ch [Nonempty D.I] [Nonempty D.K] (h : D.width = ℵ₁)
    (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    ¬ ∃ A : Set D.Space, IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A :=
  D.no_closed_discrete (h.trans_lt (lt_of_le_of_ne aleph_one_le_continuum hc.symm))

variable [Nonempty D.I] [Nonempty D.K]

theorem continuum_ch (h : D.width = 𝔠)
    (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : #D.Space = ℵ₁ :=
  (D.size_eq h).trans hc

theorem continuum_no_ch (h : D.width = 𝔠)
    (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #D.Space ≠ ℵ₁ :=
  fun he ↦ hc ((D.size_eq h).symm.trans he)

theorem power_eq (h : D.width = 2 ^ (ℵ₁ : Cardinal.{0}))
    (hc : 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠) : #D.Space = 𝔠 :=
  (D.size_eq h).trans hc

theorem power_ne (h : D.width = 2 ^ (ℵ₁ : Cardinal.{0}))
    (hc : 2 ^ (ℵ₁ : Cardinal.{0}) ≠ 𝔠) : #D.Space ≠ 𝔠 :=
  fun he ↦ hc ((D.size_eq h).symm.trans he)

theorem weight_power_eq (h : D.width = 2 ^ (ℵ₁ : Cardinal.{0}))
    (hc : 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠) : WeightAtMostContinuum D.Space :=
  D.small_weight (h.trans hc).le

theorem weight_power_ne (h : D.width = 2 ^ (ℵ₁ : Cardinal.{0}))
    (hc : 2 ^ (ℵ₁ : Cardinal.{0}) ≠ 𝔠) : ¬ WeightAtMostContinuum D.Space :=
  D.large_weight (lt_of_le_of_ne (D.power_lower h) fun he ↦ hc (h.symm.trans he.symm))

end TopologyByExample.FiniteTests.Data
