/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MetricStar
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DeterminedClassWitnesses
public import TopologyByExample.Spaces.LeafBundle019

/-!
# Metric stars over sets with `ℵ₁`, `ℵ₂` and `ℵ_ω` points

The metric star over an infinite set has the cardinality of the set. So the stars over sets with
`ℵ₁`, `ℵ₂` and `ℵ_ω` points are metrizable almost discrete spaces of these cardinalities that are
not locally countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.MetricStarCardinals

universe u

/-- The star over a set with `ℵ₁` points is almost discrete. -/
theorem alephOne_almostDiscrete :
    AlmostDiscreteSpace (MetricStar DiscreteSourceCardinalities.OrdinalSpace) :=
  have := DiscreteSourceCardinalities.ordinalSpace_uncountable
  MetricStar.almostDiscreteSpace

/-- The star over a set with `ℵ₁` points is not locally countable. -/
theorem alephOne_not_locallyCountable :
    ¬ LocallyCountableSpace (MetricStar DiscreteSourceCardinalities.OrdinalSpace) :=
  have := DiscreteSourceCardinalities.ordinalSpace_uncountable
  MetricStar.not_locallyCountableSpace

/-- The star over a set with `ℵ₁` points has `ℵ₁` points. -/
theorem alephOne_eq :
    #(MetricStar DiscreteSourceCardinalities.OrdinalSpace) = ℵ₁ :=
  have := DiscreteSourceCardinalities.ordinalSpace_uncountable
  MetricStar.mk_eq.trans DiscreteSourceCardinalities.ordinalSpace_cardinal

/-- The star over a set with `ℵ₂` points is almost discrete. -/
theorem alephTwo_almostDiscrete : AlmostDiscreteSpace (MetricStar DiscreteAlephTwo.Space) :=
  have := DiscreteAlephTwo.uncountable
  MetricStar.almostDiscreteSpace

/-- The star over a set with `ℵ₂` points is not locally countable. -/
theorem alephTwo_not_locallyCountable :
    ¬ LocallyCountableSpace (MetricStar DiscreteAlephTwo.Space) :=
  have := DiscreteAlephTwo.uncountable
  MetricStar.not_locallyCountableSpace

private theorem alephTwo_mk : #(MetricStar DiscreteAlephTwo.Space) = #DiscreteAlephTwo.Space :=
  have := DiscreteAlephTwo.uncountable
  MetricStar.mk_eq

/-- The star over a set with `ℵ_ω` points is almost discrete. -/
theorem alephOmega_almostDiscrete : AlmostDiscreteSpace (MetricStar DiscreteAlephOmega.Space) :=
  have := DiscreteAlephOmega.uncountable
  MetricStar.almostDiscreteSpace

/-- The star over a set with `ℵ_ω` points is not locally countable. -/
theorem alephOmega_not_locallyCountable :
    ¬ LocallyCountableSpace (MetricStar DiscreteAlephOmega.Space) :=
  have := DiscreteAlephOmega.uncountable
  MetricStar.not_locallyCountableSpace

private theorem alephOmega_mk :
    #(MetricStar DiscreteAlephOmega.Space) = #DiscreteAlephOmega.Space :=
  have := DiscreteAlephOmega.uncountable
  MetricStar.mk_eq

/-- The cardinality is not `ℵ₁`. -/
theorem alephTwo_ne_aleph_one :
    #(MetricStar DiscreteAlephTwo.Space) ≠ ℵ₁ :=
  alephTwo_mk ▸ DiscreteAlephTwo.ne_aleph_one

/-- The cardinality is at most `2 ^ 𝔠`. -/
theorem alephTwo_le_power :
    #(MetricStar DiscreteAlephTwo.Space) ≤ 2 ^ 𝔠 :=
  alephTwo_mk ▸ DiscreteAlephTwo.le_power

/-- The cardinality is less than `𝔠` if `ℵ₂ < 𝔠`. -/
theorem alephTwo_lt (h : (aleph 2 : Cardinal.{0}) < 𝔠) :
    #(MetricStar DiscreteAlephTwo.Space) < 𝔠 :=
  alephTwo_mk ▸ DiscreteAlephTwo.lt h

/-- The cardinality is not less than `𝔠` if `𝔠 ≤ ℵ₂`. -/
theorem alephTwo_not_lt (h : ¬ (aleph 2 : Cardinal.{0}) < 𝔠) :
    ¬ #(MetricStar DiscreteAlephTwo.Space) < 𝔠 :=
  alephTwo_mk ▸ DiscreteAlephTwo.not_lt h

/-- The cardinality exceeds `𝔠` under the continuum hypothesis. -/
theorem alephTwo_not_le_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ #(MetricStar DiscreteAlephTwo.Space) ≤ 𝔠 :=
  alephTwo_mk ▸ DiscreteAlephTwo.not_le_of_ch h

/-- The cardinality is at most `𝔠` if the continuum hypothesis fails. -/
theorem alephTwo_le_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    #(MetricStar DiscreteAlephTwo.Space) ≤ 𝔠 :=
  alephTwo_mk ▸ DiscreteAlephTwo.le_of_not_ch h

/-- The cardinality is not less than `2 ^ 𝔠` under the generalized continuum hypothesis. -/
theorem alephTwo_not_lt_of_gch (h : Cardinals.GCH.{u}) :
    ¬ #(MetricStar DiscreteAlephTwo.Space) < 2 ^ 𝔠 :=
  alephTwo_mk ▸ DiscreteAlephTwo.not_lt_of_gch h

/-- The cardinality is less than `2 ^ 𝔠` if `ℵ_ω ≤ 2 ^ 𝔠`. -/
theorem alephTwo_lt_power (h : aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) :
    #(MetricStar DiscreteAlephTwo.Space) < 2 ^ 𝔠 :=
  alephTwo_mk ▸ DiscreteAlephTwo.lt_power h

/-- The cardinality is not `ℵ₁`. -/
theorem alephOmega_ne_aleph_one :
    #(MetricStar DiscreteAlephOmega.Space) ≠ ℵ₁ :=
  alephOmega_mk ▸ DiscreteAlephOmega.ne_aleph_one

/-- The cardinality is at most `𝔠` if `ℵ_ω ≤ 𝔠`. -/
theorem alephOmega_le (h : aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    #(MetricStar DiscreteAlephOmega.Space) ≤ 𝔠 :=
  alephOmega_mk ▸ DiscreteAlephOmega.le h

/-- The cardinality exceeds `𝔠` if `ℵ_ω` does. -/
theorem alephOmega_not_le (h : ¬ aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    ¬ #(MetricStar DiscreteAlephOmega.Space) ≤ 𝔠 :=
  alephOmega_mk ▸ DiscreteAlephOmega.not_le h

/-- The cardinality is less than `2 ^ 𝔠` if `ℵ_ω ≤ 2 ^ 𝔠`. -/
theorem alephOmega_lt_power (h : aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) :
    #(MetricStar DiscreteAlephOmega.Space) < 2 ^ 𝔠 :=
  alephOmega_mk ▸ DiscreteAlephOmega.lt_of_le h

/-- The cardinality is not less than `2 ^ 𝔠` if `ℵ_ω` exceeds it. -/
theorem alephOmega_not_lt_power (h : ¬ aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) :
    ¬ #(MetricStar DiscreteAlephOmega.Space) < 2 ^ 𝔠 :=
  alephOmega_mk ▸ DiscreteAlephOmega.not_lt_of_not_le h

/-- The cardinality is less than `𝔠` if `ℵ_ω ≤ 𝔠`. -/
theorem alephOmega_lt (h : aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    #(MetricStar DiscreteAlephOmega.Space) < 𝔠 :=
  alephOmega_mk ▸ DiscreteAlephOmega.lt_continuum h

/-- The cardinality is not less than `𝔠` if `ℵ_ω` exceeds it. -/
theorem alephOmega_not_lt (h : ¬ aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    ¬ #(MetricStar DiscreteAlephOmega.Space) < 𝔠 :=
  alephOmega_mk ▸ DiscreteAlephOmega.not_lt_continuum h

end TopologyByExample.MetricStarCardinals
