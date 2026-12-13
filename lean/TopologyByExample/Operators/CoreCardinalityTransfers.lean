/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.ExactCardinalityTransfers

/-!
# Bidirectional cardinality transfers under core operators

Reflection and equivalence lemmas for cardinality bounds (`#X ≤ 2^𝔠`, `#X = 𝔠`, `#X < 𝔠`)
under sums, products, open and closed extensions, one-point compactifications, and countable
powers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.CoreCardinalityTransfers

universe u v

private theorem aleph0_le_two_power_continuum : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

/-- Cardinality at most `2^𝔠` passes along any injection. -/
theorem cardinalityAtMostTwoToContinuum_of_injective {X : Type u} {Y : Type v}
    {f : X → Y} (hf : Function.Injective f) (hY : CardinalityAtMostTwoToContinuum Y) :
    CardinalityAtMostTwoToContinuum X := by
  unfold CardinalityAtMostTwoToContinuum at *
  have h1 : Cardinal.lift.{v} #X ≤ Cardinal.lift.{u} #Y := Cardinal.lift_mk_le'.2 ⟨⟨f, hf⟩⟩
  have h2 : Cardinal.lift.{u} #Y ≤ Cardinal.lift.{u} ((2 : Cardinal.{v}) ^ 𝔠) :=
    Cardinal.lift_le.2 hY
  have h3 := h1.trans h2
  rw [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] at h3
  have h4 : Cardinal.lift.{v} #X ≤ Cardinal.lift.{v} ((2 : Cardinal.{u}) ^ 𝔠) := by
    simpa [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] using h3
  exact Cardinal.lift_le.1 h4

/-- A disjoint sum has cardinality at most `2^𝔠` iff both summands do. -/
theorem cardinalityAtMostTwoToContinuum_sum_iff {X : Type u} {Y : Type v} :
    CardinalityAtMostTwoToContinuum (X ⊕ Y) ↔
      CardinalityAtMostTwoToContinuum X ∧ CardinalityAtMostTwoToContinuum Y := by
  constructor
  · intro h
    exact ⟨cardinalityAtMostTwoToContinuum_of_injective Sum.inl_injective h,
      cardinalityAtMostTwoToContinuum_of_injective Sum.inr_injective h⟩
  · rintro ⟨hX, hY⟩
    unfold CardinalityAtMostTwoToContinuum at *
    rw [mk_sum]
    have hX' : Cardinal.lift.{v} #X ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
      simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{v}.2 hX
    have hY' : Cardinal.lift.{u} #Y ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
      simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{u}.2 hY
    exact (add_le_add hX' hY').trans_eq (add_eq_self aleph0_le_two_power_continuum)

/-- A product of two spaces each of cardinality at most `2^𝔠` has cardinality at most `2^𝔠`. -/
theorem cardinalityAtMostTwoToContinuum_prod_univ {X : Type u} {Y : Type v}
    (hX : CardinalityAtMostTwoToContinuum X) (hY : CardinalityAtMostTwoToContinuum Y) :
    CardinalityAtMostTwoToContinuum (X × Y) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_prod]
  have hX' : Cardinal.lift.{v} #X ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
    simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{v}.2 hX
  have hY' : Cardinal.lift.{u} #Y ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
    simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{u}.2 hY
  exact (mul_le_mul' hX' hY').trans_eq (mul_eq_self aleph0_le_two_power_continuum)

/-- A product of nonempty spaces has cardinality at most `2^𝔠` iff both factors do. -/
theorem cardinalityAtMostTwoToContinuum_prod_iff {X : Type u} {Y : Type v}
    [Nonempty X] [Nonempty Y] :
    CardinalityAtMostTwoToContinuum (X × Y) ↔
      CardinalityAtMostTwoToContinuum X ∧ CardinalityAtMostTwoToContinuum Y := by
  constructor
  · intro h
    refine ⟨cardinalityAtMostTwoToContinuum_of_injective (f := fun x ↦ (x, Classical.arbitrary Y))
        (fun _ _ hxy ↦ (Prod.mk.inj hxy).1) h,
      cardinalityAtMostTwoToContinuum_of_injective (f := fun y ↦ (Classical.arbitrary X, y))
        (fun _ _ hxy ↦ (Prod.mk.inj hxy).2) h⟩
  · rintro ⟨hX, hY⟩
    exact cardinalityAtMostTwoToContinuum_prod_univ hX hY

/-- An open extension has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_openExtension_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (OpenExtension X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_openExtension⟩

/-- A closed extension has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_closedExtension_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (ClosedExtension X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_closedExtension⟩

/-- A one-point compactification has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_onePoint_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (OnePoint X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_onePoint⟩

/-- A countable power has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_power_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (ℕ → X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (f := fun x _ ↦ x)
      (fun _ _ h ↦ congrFun h 0),
    cardinalityAtMostTwoToContinuum_power⟩

/-- Adding a single point preserves and reflects cardinality `< 𝔠`. -/
theorem cardinalityLessThanContinuum_option_iff {X : Type u} :
    CardinalityLessThanContinuum (Option X) ↔ CardinalityLessThanContinuum X := by
  refine ⟨fun h ↦ ?_, ExactCardinalityTransfers.option_less⟩
  unfold CardinalityLessThanContinuum at *
  exact (Cardinal.mk_le_of_injective (Option.some_injective X)).trans_lt h

/-- Adding a single point preserves and reflects continuum cardinality. -/
theorem cardinalityContinuum_option_iff {X : Type u} :
    CardinalityContinuum (Option X) ↔ CardinalityContinuum X := by
  refine ⟨fun h ↦ ?_, ExactCardinalityTransfers.option⟩
  unfold CardinalityContinuum at *
  have hle : #X ≤ 𝔠 := (Cardinal.mk_le_of_injective (Option.some_injective X)).trans h.le
  rcases hle.lt_or_eq with hlt | heq
  · exfalso
    have : #(Option X) < 𝔠 := ExactCardinalityTransfers.option_less hlt
    exact this.ne h
  · exact heq

/-- An open extension has cardinality `𝔠` iff the base space does. -/
theorem cardinalityContinuum_openExtension_iff {X : Type u} :
    CardinalityContinuum (OpenExtension X) ↔ CardinalityContinuum X :=
  cardinalityContinuum_option_iff

/-- An open extension has cardinality `< 𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_openExtension_iff {X : Type u} :
    CardinalityLessThanContinuum (OpenExtension X) ↔ CardinalityLessThanContinuum X :=
  cardinalityLessThanContinuum_option_iff

/-- A closed extension has cardinality `𝔠` iff the base space does. -/
theorem cardinalityContinuum_closedExtension_iff {X : Type u} :
    CardinalityContinuum (ClosedExtension X) ↔ CardinalityContinuum X :=
  cardinalityContinuum_option_iff

/-- A closed extension has cardinality `< 𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_closedExtension_iff {X : Type u} :
    CardinalityLessThanContinuum (ClosedExtension X) ↔ CardinalityLessThanContinuum X :=
  cardinalityLessThanContinuum_option_iff

end TopologyByExample.CoreCardinalityTransfers
