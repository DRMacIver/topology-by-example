/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerAbsorb
public import TopologyByExample.Spaces.SplitPowerBeta
public import TopologyByExample.Spaces.SplitPowerDivergent
public import TopologyByExample.Spaces.SplitPowerInteriors
public import TopologyByExample.Spaces.SplitPowerJones
public import TopologyByExample.Spaces.SplitPowerMotion
public import TopologyByExample.Spaces.SplitPowerOperation
public import TopologyByExample.Spaces.SplitPowerParameters
public import TopologyByExample.Spaces.SplitPowerSingle
public import TopologyByExample.Spaces.SplitPowerSpectrum

/-!
# Finite, countable and uncountable powers of split Cantor compacta

Bring together the cardinal calculations, matching theorem and
separation properties. At the first uncountable power, the
cardinality, sequential compactness and existence of a copy of βℕ
have three different set-theoretic criteria.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem compact : CompactSpace (I → A.Point) := inferInstance

theorem t2 : T2Space (I → A.Point) := inferInstance

theorem inhabited : Nonempty (I → A.Point) := by
  have := A.nontrivial
  infer_instance

theorem not_separable (h : 𝔠 < #I) : ¬SeparableSpace (I → A.Point) :=
  fun he ↦ h.not_ge ((A.separable_iff I).mp he)

theorem uncountable_size [Uncountable I] : ¬#(I → A.Point) = ℵ₁ := by
  rw [A.large_card I aleph0_lt_mk.le]
  exact ((aleph_one_le_iff.mpr aleph0_lt_mk).trans_lt (Cardinal.cantor _)).ne'

theorem index_size (h : #I = ℵ₁) : #(I → A.Point) = 2 ^ ℵ₁ := by
  have := uncountable_one h
  rw [A.large_card I aleph0_lt_mk.le, h]

theorem index_beta (h : #I = ℵ₁) (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ContainsBetaNat (I → A.Point) :=
  A.beta_large I (hc.trans h.symm).le

theorem index_no_beta (h : #I = ℵ₁) (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    ¬ContainsBetaNat (I → A.Point) := by
  have := uncountable_one h
  exact fun hb ↦ hc ((((A.beta_iff I).mp hb).antisymm (small_one h)).trans h)

theorem index_no_cdh (h : #I = ℵ₁) (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬CountableDenseHomogeneousSpace (I → A.Point) :=
  A.no_cdh I (h.trans hc.symm)

end SplitSet

end TopologyByExample.SplitPower
