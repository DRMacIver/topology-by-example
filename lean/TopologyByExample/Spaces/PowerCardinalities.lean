/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Theorems.CardinalityTransfers

/-!
# `TopologyByExample.Spaces.PowerCardinalities`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.RationalsPower
section _Consolidated_001

/-!
# The countable power of the rationals

The space `ℕ → ℚ` of all rational sequences with the product topology. Its row of properties
follows from the transfer theorems of the countable power; this file proves the result about it
shown on its page:

* `TopologyByExample.RationalsPower.nonempty_homeomorph_prod`: it is homeomorphic to its square.

The homeomorphism splits a sequence into its terms of even and of odd index; it works for the
countable power of any space (`TopologyByExample.RationalsPower.piNatHomeomorphProd`). The general
statement, that the countable power of any space is homeomorphic to its square and to its own
countable power, is `TopologyByExample.RationalsPower.nonempty_homeomorph_prod_and_pi`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace RationalsPower

/-- The countable power of any space is homeomorphic to its square: a sequence corresponds to the
pair of its terms of even index and of odd index. -/
def piNatHomeomorphProd (X : Type*) [TopologicalSpace X] : (ℕ → X) ≃ₜ (ℕ → X) × (ℕ → X) :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Equiv.natSumNatEquivNat.symm).trans
    Homeomorph.sumArrowHomeomorphProdArrow

/-- The countable power of any space is homeomorphic to its own countable power, through the
pairing bijection `ℕ × ℕ ≃ ℕ`. -/
def piNatHomeomorphPiNat (X : Type*) [TopologicalSpace X] : (ℕ → X) ≃ₜ (ℕ → ℕ → X) :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Nat.pairEquiv.symm).trans Homeomorph.piCurry

/-- The countable power of any space is homeomorphic to its square and to its own countable
power. -/
theorem nonempty_homeomorph_prod_and_pi (X : Type*) [TopologicalSpace X] :
    Nonempty ((ℕ → X) ≃ₜ (ℕ → X) × (ℕ → X)) ∧ Nonempty ((ℕ → X) ≃ₜ (ℕ → ℕ → X)) :=
  ⟨⟨piNatHomeomorphProd X⟩, ⟨piNatHomeomorphPiNat X⟩⟩

/-- The countable power `ℕ → ℚ` of the rationals is homeomorphic to its square. -/
theorem nonempty_homeomorph_prod : Nonempty ((ℕ → ℚ) ≃ₜ (ℕ → ℚ) × (ℕ → ℚ)) :=
  ⟨piNatHomeomorphProd ℚ⟩

end RationalsPower

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.PowerCardinalities
section _Consolidated_002

/-!
# Continuum cardinalities of powers and the double arrow

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.PowerCardinalities

/-- A countable power of an infinite set of size at most continuum has size continuum. -/
theorem power_of_infinite {X : Type*} [Infinite X] (h : #X ≤ 𝔠) :
    CardinalityContinuum (ℕ → X) := by
  unfold CardinalityContinuum
  rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero]
  apply le_antisymm
  · exact (power_le_power_right h).trans_eq continuum_power_aleph0
  · exact aleph0_power_aleph0 ▸ power_le_power_right (aleph0_le_mk X)

/-- Countable powers preserve continuum cardinality. -/
theorem power {X : Type*} (h : CardinalityContinuum X) : CardinalityContinuum (ℕ → X) := by
  unfold CardinalityContinuum at *
  rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero, h, continuum_power_aleph0]

/-- The Cantor space has cardinality continuum. -/
theorem cantor : CardinalityContinuum (ℕ → Bool) := by
  unfold CardinalityContinuum
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0]

/-- Baire space has cardinality continuum. -/
theorem baire : CardinalityContinuum (ℕ → ℕ) := by
  apply power_of_infinite
  rw [mk_nat]
  exact aleph0_le_continuum

/-- The countable power of the rationals has cardinality continuum. -/
theorem rationals : CardinalityContinuum (ℕ → ℚ) :=
  power_of_infinite ((mk_le_aleph0).trans aleph0_le_continuum)

/-- The countable power of the reals has cardinality continuum. -/
theorem reals : CardinalityContinuum (ℕ → ℝ) := power mk_real

/-- The Hilbert cube has cardinality continuum. -/
theorem hilbertCube : CardinalityContinuum (ℕ → unitInterval) := power mk_unitInterval

/-- The countable power of the discrete reals has cardinality continuum. -/
theorem baireMetric : CardinalityContinuum (ℕ → WithDiscreteTopology ℝ) :=
  power discreteReals_cardinalityContinuum

/-- The countable power of the first uncountable ordinal has cardinality continuum. -/
theorem omegaOne : CardinalityContinuum (ℕ → OmegaOne) :=
  power_of_infinite omegaOne_cardinal_le_continuum

/-- The double-arrow space has cardinality continuum. -/
theorem doubleArrow : CardinalityContinuum DoubleArrow := by
  unfold CardinalityContinuum
  apply le_antisymm
  · have h := mk_set_le (Set.Icc DoubleArrow.leftEnd DoubleArrow.rightEnd)
    have he : #(unitInterval ×ₗ Bool) ≤ 𝔠 := by
      change #(unitInterval × Bool) ≤ 𝔠
      rw [mk_prod, lift_uzero, lift_uzero, mk_unitInterval, mk_bool]
      exact (mul_le_mul' le_rfl ((natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum)).trans_eq
        continuum_mul_self
    exact h.trans he
  · simpa only [mk_unitInterval] using mk_le_of_surjective DoubleArrow.surjective_proj

end TopologyByExample.PowerCardinalities

end
end _Consolidated_002
