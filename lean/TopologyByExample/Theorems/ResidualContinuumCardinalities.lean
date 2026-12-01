/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.NestedRectangles

/-!
# Residual continuum computations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Set
open scoped TopologyByExample
namespace TopologyByExample.ResidualContinuumCardinalities

/-- The Franklin–Rajagopalan space has cardinality equal to the tower number. -/
theorem franklinRajagopalan_cardinal : #FranklinRajagopalan = 𝔱 := by
  change #(ℕ ⊕ towerLength.ToType) = 𝔱
  rw [mk_sum, lift_id, lift_id, mk_nat, mk_toType_towerLength, add_comm]
  exact add_eq_left aleph0_lt_towerNumber.le aleph0_lt_towerNumber.le

/-- The countable power of the Franklin–Rajagopalan space has continuum size. -/
theorem franklinRajagopalanPower : CardinalityContinuum (ℕ → FranklinRajagopalan) := by
  let : Infinite FranklinRajagopalan := by
    apply infinite_iff.2
    rw [franklinRajagopalan_cardinal]
    exact aleph0_lt_towerNumber.le
  exact PowerCardinalities.power_of_infinite
    (franklinRajagopalan_cardinal.le.trans towerNumber_le_continuum)

/-- The nested rectangles contain a real line and lie in the real plane. -/
theorem nestedRectangles : CardinalityContinuum NestedRectangles := by
  unfold CardinalityContinuum
  apply le_antisymm
  · exact (mk_subtype_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
  · let f : ℝ → NestedRectangles := fun y => ⟨(1,y), Or.inl (by simp)⟩
    simpa only [mk_real] using mk_le_of_injective (f := f)
      (fun a b h => congrArg (fun x : NestedRectangles => x.val.2) h)

/-- Collapsing the integers in the real line preserves continuum cardinality. -/
theorem countableBouquet : CardinalityContinuum CountableBouquet := by
  unfold CardinalityContinuum
  apply le_antisymm
  · simpa only [mk_real] using mk_le_of_surjective
      (Collapse.surjective_mk (A := integerPoints))
  · let f : Ioo (0 : ℝ) 1 → CountableBouquet := fun x =>
      Collapse.mk integerPoints x
    have hf : Function.Injective f := by
      intro x y h
      apply Subtype.ext
      apply Collapse.eq_of_mk_eq_mk_of_notMem h
      rintro ⟨n, hn⟩
      have h0 : (0 : ℤ) < n := by exact_mod_cast (hn ▸ x.property.1)
      have h1 : n < (1 : ℤ) := by exact_mod_cast (hn ▸ x.property.2)
      omega
    simpa only [mk_Ioo_real zero_lt_one] using mk_le_of_injective hf

end TopologyByExample.ResidualContinuumCardinalities
