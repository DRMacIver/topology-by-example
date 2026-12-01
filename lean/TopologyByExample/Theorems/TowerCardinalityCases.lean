/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.FranklinRajagopalanPlank
public import TopologyByExample.Theorems.ExactCardinalityTransfers

/-!
# Tower-number cardinality cases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
open scoped TopologyByExample
namespace TopologyByExample.TowerCardinalityCases

/-- Under CH the tower number equals continuum. -/
theorem of_ch (h : (𝔠 : Cardinal.{0}) = aleph 1) : 𝔱 = 𝔠 :=
  (towerNumber_eq_aleph_one_of_continuum_eq h).trans h.symm

/-- A space of tower-number size has continuum size when the two cardinals agree. -/
theorem continuum {X : Type} (hX : #X = 𝔱) (h : 𝔱 = 𝔠) : CardinalityContinuum X :=
  hX.trans h

/-- A space of tower-number size is not smaller than continuum when they agree. -/
theorem not_less {X : Type} (hX : #X = 𝔱) (h : 𝔱 = 𝔠) :
    ¬ CardinalityLessThanContinuum X := by
  unfold CardinalityLessThanContinuum
  rw [hX, h]
  exact lt_irrefl _

/-- If the tower number differs from continuum, a space of that size is smaller. -/
theorem less {X : Type} (hX : #X = 𝔱) (h : 𝔱 ≠ 𝔠) : CardinalityLessThanContinuum X := by
  unfold CardinalityLessThanContinuum
  rw [hX]
  exact lt_of_le_of_ne towerNumber_le_continuum h

/-- The corresponding negative continuum-cardinality case. -/
theorem not_continuum {X : Type} (hX : #X = 𝔱) (h : 𝔱 ≠ 𝔠) :
    ¬ CardinalityContinuum X := fun hx => h (hX.symm.trans hx)

/-- Adding one point to the Franklin–Rajagopalan carrier preserves its size. -/
theorem point : #FranklinRajagopalanPoint = 𝔱 := by
  change #(Option FranklinRajagopalan) = 𝔱
  rw [mk_option, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  exact add_eq_left aleph0_lt_towerNumber.le (one_le_aleph0.trans aleph0_lt_towerNumber.le)

/-- The product with its one-point compactification also has tower-number size. -/
theorem plank : #(FranklinRajagopalan × OnePoint FranklinRajagopalan) = 𝔱 := by
  rw [mk_prod, lift_id, lift_id, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  change 𝔱 * #(Option FranklinRajagopalan) = 𝔱
  rw [show #(Option FranklinRajagopalan) = 𝔱 from point]
  exact mul_eq_self aleph0_lt_towerNumber.le

/-- Adjoining the compactified rational-sequence space gives continuum size. -/
theorem plusCompactification :
    CardinalityContinuum (FranklinRajagopalan ⊕ OnePoint RationalSequence) := by
  unfold CardinalityContinuum
  rw [mk_sum, lift_id, lift_id, ResidualContinuumCardinalities.franklinRajagopalan_cardinal]
  have h : #(OnePoint RationalSequence) = 𝔠 :=
    ExactCardinalityTransfers.onePoint CoordinateCardinalities.rationalSequence
  rw [h, add_comm]
  exact add_eq_left aleph0_le_continuum towerNumber_le_continuum

end TopologyByExample.TowerCardinalityCases
