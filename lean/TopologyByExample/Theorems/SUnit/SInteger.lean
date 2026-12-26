/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Finiteness
public import Mathlib.RingTheory.DedekindDomain.SInteger

/-!
# The unit equation on the group of S-units and the ring of S-integers

The absolute value at a finite place is one exactly when the corresponding
multiplicative valuation is one. Thus the first coordinates treated by the
product formula are precisely the first coordinates of the unit equation over
the group of S-units, or equivalently over the ring of S-integers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set NumberField Polynomial

namespace TopologyByExample.UnitEquation

variable {K : Type*} [Field K] [NumberField K]
  {S : Set (IsDedekindDomain.HeightOneSpectrum (𝓞 K))}

/-- Absolute value one is equivalent to multiplicative valuation one. -/
theorem finitePlace_eq_one_iff (v : FinitePlace K) (x : K) :
    v x = 1 ↔ v.maximalIdeal.valuation K x = 1 := by
  rw [← FinitePlace.norm_embedding_eq, FinitePlace.norm_embedding']
  norm_cast
  exact map_eq_one_iff _ (WithZeroMulInt.toNNReal_strictMono
    (NumberField.HeightOneSpectrum.one_lt_absNorm_nnreal v.maximalIdeal)).injective

/-- The finite places corresponding to a finite set of prime ideals. -/
noncomputable def placesOfPrimes (hs : S.Finite) : Finset (FinitePlace K) :=
  (hs.preimage FinitePlace.maximalIdeal_injective.injOn).toFinset

/-- Membership in the allowed support can be read on the corresponding prime ideal. -/
theorem mem_placesOfPrimes (hs : S.Finite) (v : FinitePlace K) :
    v ∈ placesOfPrimes hs ↔ v.maximalIdeal ∈ S :=
  Finite.mem_toFinset _

/-- The S-units are the nonzero elements with absolute value one at all the omitted
finite places. -/
theorem exists_unit_iff (hs : S.Finite) (x : K) :
    (∃ u : S.unit K, ((u : Kˣ) : K) = x) ↔
      x ≠ 0 ∧ ∀ v : FinitePlace K, v ∉ placesOfPrimes hs → v x = 1 := by
  constructor
  · rintro ⟨u, rfl⟩
    exact ⟨u.val.ne_zero, fun v hv ↦ (finitePlace_eq_one_iff _ _).mpr
      (S.unit_valuation_eq_one K u fun h ↦ hv ((mem_placesOfPrimes hs v).mpr h))⟩
  rintro ⟨hx, hu⟩
  refine ⟨⟨Units.mk0 x hx, ?_⟩, rfl⟩
  intro p hp
  have hv : FinitePlace.mk p ∉ placesOfPrimes hs := by
    rwa [mem_placesOfPrimes, FinitePlace.maximalIdeal_mk]
  have h := (finitePlace_eq_one_iff _ _).mp (hu _ hv)
  rwa [FinitePlace.maximalIdeal_mk] at h

/-- In coordinates the equation requires both terms to be values of S-units. -/
theorem mem_sUnitSolutions_iff (hs : S.Finite) (x : K) :
    x ∈ sUnitSolutions (placesOfPrimes hs) ↔
      (∃ u : S.unit K, ((u : Kˣ) : K) = x) ∧
      (∃ v : S.unit K, ((v : Kˣ) : K) = 1 - x) := by
  rw [exists_unit_iff hs, exists_unit_iff hs]
  exact ⟨fun hx ↦ ⟨⟨hx.1, fun v hv ↦ (hx.2.2 v hv).1⟩,
    hx.2.1, fun v hv ↦ (hx.2.2 v hv).2⟩,
    fun hx ↦ ⟨hx.1.1, hx.2.1, fun v hv ↦ ⟨hx.1.2 v hv, hx.2.2 v hv⟩⟩⟩

/-- Evaluation at first coordinates identifies the solutions over the ring of S-integers. -/
theorem image_integer_units (hs : S.Finite) :
    (Subtype.val : S.integer K → K) '' {a | IsUnit a ∧ IsUnit (1 - a)} =
      sUnitSolutions (placesOfPrimes hs) := by
  ext x
  rw [mem_sUnitSolutions_iff hs]
  constructor
  · rintro ⟨a, ⟨⟨u, hu⟩, ⟨v, hv⟩⟩, rfl⟩
    exact ⟨⟨(S.unitEquivUnitsInteger K).symm u, congrArg Subtype.val hu⟩,
      ⟨(S.unitEquivUnitsInteger K).symm v, congrArg Subtype.val hv⟩⟩
  rintro ⟨⟨u, rfl⟩, ⟨v, hv⟩⟩
  exact ⟨(S.unitEquivUnitsInteger K u).val, ⟨(S.unitEquivUnitsInteger K u).isUnit,
    ⟨S.unitEquivUnitsInteger K v, Subtype.ext hv⟩⟩, rfl⟩

/-- Finiteness of the unit equation over the S-integers from the finite-place theorem. -/
theorem finite_sIntegers (hs : S.Finite) :
    {a : S.integer K | IsUnit a ∧ IsUnit (1 - a)}.Finite := by
  have h := finite_sUnitSolutions (placesOfPrimes hs)
  rw [← image_integer_units hs] at h
  exact h.of_finite_image Subtype.val_injective.injOn

/-- Finiteness of ordered pairs of S-units adding to one from the finite-place theorem. -/
theorem finite_sUnits (hs : S.Finite) :
    {p : S.unit K × S.unit K | ((p.1 : Kˣ) : K) + ((p.2 : Kˣ) : K) = 1}.Finite := by
  let f : S.unit K × S.unit K → K := fun p ↦ p.1.val.val
  refine Set.Finite.of_finite_image (f := f)
    ((finite_sUnitSolutions (placesOfPrimes hs)).subset ?_) ?_
  · rintro _ ⟨⟨u, v⟩, h, rfl⟩
    exact (mem_sUnitSolutions_iff hs _).mpr
      ⟨⟨u, rfl⟩, ⟨v, eq_sub_of_add_eq' h⟩⟩
  · rintro ⟨u, v⟩ h ⟨u', v'⟩ h' he
    have hu : u = u' := Subtype.ext (Units.ext he)
    subst u'
    exact Prod.ext rfl (Subtype.ext (Units.ext (add_left_cancel (h.trans h'.symm))))

end TopologyByExample.UnitEquation
